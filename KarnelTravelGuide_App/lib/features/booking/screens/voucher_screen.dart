import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../../app/route_names.dart';
import '../../../app/theme.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/utils/helpers.dart';
import '../../../models/booking.dart';
import '../../../models/tour.dart';
import '../../../models/transport.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/error_state_widget.dart';
import '../../../shared/widgets/loading_widget.dart';
import '../providers/booking_provider.dart';
import 'paypal_webview_screen.dart';

class VoucherScreen extends StatefulWidget {
  const VoucherScreen({super.key, required this.bookingCode});

  final String bookingCode;

  @override
  State<VoucherScreen> createState() => _VoucherScreenState();
}

class _VoucherScreenState extends State<VoucherScreen> {
  BookingModel? _booking;
  bool _isLoading = true;
  String? _error;

  bool _loadingItinerary = false;
  final Map<int, TourModel> _toursByDetailIndex = {};
  final Map<int, TransportSchedule> _schedulesByDetailIndex = {};

  PayPalOrderResponse? _paypalOrder;
  Timer? _holdTimer;
  int _holdSeconds = 0;
  String? _resultStatus; // 'paid' or 'cancelled'

  @override
  void initState() {
    super.initState();
    _loadBooking();
  }

  @override
  void dispose() {
    _holdTimer?.cancel();
    super.dispose();
  }

  Future<void> _loadBooking() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final provider = context.read<BookingProvider>();
      final b = await provider.getBookingByCode(widget.bookingCode);
      if (!mounted) return;
      setState(() {
        _booking = b;
        _isLoading = false;
      });
      _syncHoldTimer(b);
      _loadScheduleDetails(b);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  Future<void> _loadScheduleDetails(BookingModel booking) async {
    if (booking.details.isEmpty) return;
    final provider = context.read<BookingProvider>();
    setState(() {
      _loadingItinerary = true;
      _toursByDetailIndex.clear();
      _schedulesByDetailIndex.clear();
    });

    final futures = <Future<void>>[];
    for (var i = 0; i < booking.details.length; i++) {
      final d = booking.details[i];
      final cat = d.serviceCategory.toUpperCase();
      if (cat == 'TOUR' || (cat.isEmpty && booking.bookingType.toUpperCase() == 'TOUR')) {
        futures.add(() async {
          final tour = await provider.resolveTourForDetail(d);
          if (tour != null && mounted) {
            _toursByDetailIndex[i] = tour;
          }
        }());
      } else if (cat == 'TRANSPORT_TICKET' || cat == 'TRANSPORT') {
        futures.add(() async {
          final sched = await provider.resolveScheduleForDetail(d);
          if (sched != null && mounted) {
            _schedulesByDetailIndex[i] = sched;
          }
        }());
      }
    }

    await Future.wait(futures);
    if (!mounted) return;
    setState(() => _loadingItinerary = false);
  }

  void _syncHoldTimer(BookingModel b) {
    _holdTimer?.cancel();
    if (!b.canContinuePayPalPayment) {
      _holdSeconds = 0;
      return;
    }
    _holdSeconds = b.effectiveHoldSecondsRemaining;
    if (_holdSeconds <= 0) return;

    _holdTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_holdSeconds <= 0) {
        timer.cancel();
      } else {
        setState(() => _holdSeconds--);
      }
    });
  }

  Future<void> _startPayPal(BookingModel booking) async {
    final provider = context.read<BookingProvider>();
    final order = await provider.createPayPalOrder(booking.bookingCode);
    if (!mounted) return;
    if (order != null && order.approvalUrl.isNotEmpty) {
      setState(() => _paypalOrder = order);
      final approved = await Navigator.of(context).push<bool>(
        MaterialPageRoute(
          builder: (_) => PayPalWebViewScreen(approvalUrl: order.approvalUrl),
        ),
      );
      if (!mounted) return;
      if (approved == true) {
        await _capturePayPal(booking);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('PayPal checkout was cancelled. You can retry below.')),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(provider.error ?? 'Could not initialize PayPal.')),
      );
    }
  }

  Future<void> _capturePayPal(BookingModel booking) async {
    if (_paypalOrder == null) return;
    final provider = context.read<BookingProvider>();
    final ok = await provider.capturePayPalOrder(
      paypalOrderId: _paypalOrder!.paypalOrderId,
      bookingCode: booking.bookingCode,
    );
    if (!mounted) return;
    if (ok) {
      _holdTimer?.cancel();
      _resultStatus = 'paid';
      _paypalOrder = null;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Payment verified! Your booking is confirmed.')),
      );
      await _loadBooking();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(provider.error ?? 'Payment not yet completed.')),
      );
    }
  }

  Future<void> _cancelPending(BookingModel booking) async {
    final tr = context.tr;
    final reasonCtrl = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('cancel_reservation')),
        content: TextField(
          controller: reasonCtrl,
          maxLines: 2,
          decoration: InputDecoration(
            labelText: tr('cancel_reason'),
            hintText: tr('cancel_reason_hint'),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('keep'))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(tr('cancel_booking_btn')),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      final ok = await context.read<BookingProvider>().cancelBooking(
            booking.bookingCode,
            reasonCtrl.text.trim().isEmpty ? 'Cancelled by traveler' : reasonCtrl.text.trim(),
          );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(ok ? tr('booking_cancelled') : (context.read<BookingProvider>().error ?? 'Error'))),
        );
        if (ok) {
          _holdTimer?.cancel();
          _resultStatus = 'cancelled';
          await _loadBooking();
        }
      }
    }
    reasonCtrl.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    final provider = context.watch<BookingProvider>();
    final b = _booking;
    final hasVoucher = b?.hasIssuedVoucher ?? false;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          Navigator.of(context).pop(_resultStatus);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            b == null
                ? tr('booking_details_title')
                : (hasVoucher ? tr('booking_voucher_title') : tr('booking_details_title')),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.of(context).pop(_resultStatus),
          ),
        ),
        body: _isLoading
            ? LoadingWidget(message: tr('loading_evoucher'))
            : (_error != null || b == null)
                ? ErrorStateWidget(
                    message: _error ?? 'Booking details not found.',
                    onRetry: _loadBooking,
                  )
                : RefreshIndicator(
                    onRefresh: _loadBooking,
                    child: ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [AppColors.primary, AppColors.primaryDark],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    hasVoucher ? tr('official_evoucher') : tr('reservation_summary'),
                                    style: AppTheme.eyebrow(color: const Color(0xFFA6E9DF)),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: Colors.white24,
                                      borderRadius: BorderRadius.circular(50),
                                    ),
                                    child: Text(
                                      b.bookingStatus,
                                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 11.5),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      b.bookingCode,
                                      style: AppTheme.editorialHeading(fontSize: 24, color: Colors.white),
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.copy_rounded, color: Colors.white70, size: 20),
                                    onPressed: () {
                                      Clipboard.setData(ClipboardData(text: b.bookingCode));
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text('Booking code copied!')),
                                      );
                                    },
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Karnel Travel Guide • ${b.bookingType}',
                                style: const TextStyle(color: Color(0xFFC9DCE7), fontSize: 13),
                              ),
                            ],
                          ),
                        ),

                        // Resume PayPal Payment section for pending PayPal holds
                        if (b.canContinuePayPalPayment) ...[
                          const SizedBox(height: 14),
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: _holdSeconds > 0 ? AppColors.accentLight : AppColors.errorBg,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: _holdSeconds > 0 ? AppColors.accent : AppColors.error,
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  _holdSeconds > 0 ? Icons.timer_outlined : Icons.timer_off_outlined,
                                  color: _holdSeconds > 0 ? AppColors.accentDark : AppColors.error,
                                  size: 26,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _holdSeconds > 0 ? tr('reservation_held') : tr('hold_expired'),
                                        style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary, fontSize: 14.5),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        _holdSeconds > 0
                                            ? '${tr('complete_payment_within')} ${AppHelpers.formatHoldTimer(_holdSeconds)}'
                                            : tr('create_new_reservation'),
                                        style: const TextStyle(fontSize: 12.5, color: AppColors.text),
                                      ),
                                      if (_holdSeconds > 0) ...[
                                        const SizedBox(height: 2),
                                        Text(
                                          tr('payment_pending_note'),
                                          style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          if (_paypalOrder == null)
                            AppButton(
                              label: tr('proceed_paypal'),
                              icon: Icons.payment_rounded,
                              variant: AppButtonVariant.secondary,
                              isLoading: provider.isSubmitting,
                              onPressed: _holdSeconds > 0 ? () => _startPayPal(b) : null,
                            )
                          else ...[
                            AppButton(
                              label: tr('confirm_verify_paypal'),
                              icon: Icons.verified_rounded,
                              variant: AppButtonVariant.secondary,
                              isLoading: provider.isSubmitting,
                              onPressed: () => _capturePayPal(b),
                            ),
                            const SizedBox(height: 8),
                            AppButton(
                              label: tr('reopen_paypal'),
                              variant: AppButtonVariant.outline,
                              onPressed: () async {
                                final approved = await Navigator.of(context).push<bool>(
                                  MaterialPageRoute(
                                    builder: (_) => PayPalWebViewScreen(approvalUrl: _paypalOrder!.approvalUrl),
                                  ),
                                );
                                if (approved == true && mounted) {
                                  await _capturePayPal(b);
                                }
                              },
                            ),
                          ],
                          const SizedBox(height: 8),
                          AppButton(
                            label: tr('cancel_reservation'),
                            variant: AppButtonVariant.danger,
                            isLoading: provider.isSubmitting,
                            onPressed: () => _cancelPending(b),
                          ),
                        ],

                        const SizedBox(height: 14),
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(tr('lead_traveler'), style: AppTheme.eyebrow()),
                                const SizedBox(height: 10),
                                _row(tr('full_name'), b.customerName),
                                _row(tr('email_address'), b.customerEmail),
                                _row(tr('phone_number'), b.customerPhone),
                                _row(tr('service_date'), AppHelpers.formatDate(b.serviceStartDate)),
                                _row(tr('payment_label'), '${b.paymentMethod} (${b.paymentStatus})'),
                                if (b.notes.isNotEmpty) _row(tr('notes_label'), b.notes),
                              ],
                            ),
                          ),
                        ),
                        if (b.details.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(tr('itemized_services'), style: AppTheme.eyebrow()),
                                  const SizedBox(height: 10),
                                  ...List.generate(b.details.length, (i) {
                                    final d = b.details[i];
                                    final tour = _toursByDetailIndex[i];
                                    return Padding(
                                      padding: const EdgeInsets.only(bottom: 10),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(d.itemName, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary)),
                                                    const SizedBox(height: 2),
                                                    Text('${d.serviceCategory} • Qty ${d.quantity}', style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
                                                    if (d.checkInDate != null && d.checkOutDate != null) ...[
                                                      const SizedBox(height: 4),
                                                      Text(
                                                        '${tr('check_in_out_label')}: ${AppHelpers.formatDate(d.checkInDate)} → ${AppHelpers.formatDate(d.checkOutDate)}',
                                                        style: const TextStyle(color: AppColors.secondaryDark, fontSize: 12, fontWeight: FontWeight.w600),
                                                      ),
                                                    ],
                                                    if (d.providerName.isNotEmpty) ...[
                                                      const SizedBox(height: 2),
                                                      Text(d.providerName, style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
                                                    ],
                                                  ],
                                                ),
                                              ),
                                              const SizedBox(width: 12),
                                              Text(AppHelpers.formatPrice(d.subtotal), style: const TextStyle(fontWeight: FontWeight.w700)),
                                            ],
                                          ),
                                          if (d.providerId != null && d.providerId! > 0) ...[
                                            const SizedBox(height: 8),
                                            Align(
                                              alignment: Alignment.centerLeft,
                                              child: TextButton.icon(
                                                style: TextButton.styleFrom(
                                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                  minimumSize: Size.zero,
                                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                                ),
                                                onPressed: () => Navigator.pushNamed(
                                                  context,
                                                  AppRoutes.serviceDetail,
                                                  arguments: d.providerId,
                                                ),
                                                icon: const Icon(Icons.hotel_outlined, size: 16),
                                                label: Text(tr('view_property')),
                                              ),
                                            ),
                                          ] else if (tour != null && tour.itineraries.isEmpty) ...[
                                            const SizedBox(height: 8),
                                            Align(
                                              alignment: Alignment.centerLeft,
                                              child: TextButton.icon(
                                                style: TextButton.styleFrom(
                                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                  minimumSize: Size.zero,
                                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                                ),
                                                onPressed: () => Navigator.pushNamed(
                                                  context,
                                                  AppRoutes.tourDetail,
                                                  arguments: tour.tourId,
                                                ),
                                                icon: const Icon(Icons.map_outlined, size: 16),
                                                label: Text(tr('view_full_tour')),
                                              ),
                                            ),
                                          ],
                                        ],
                                      ),
                                    );
                                  }),
                                ],
                              ),
                            ),
                          ),
                        ],

                        // Trip Schedule & Day-by-Day Itinerary section
                        if (_loadingItinerary) ...[
                          const SizedBox(height: 12),
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.secondary),
                                  ),
                                  const SizedBox(width: 12),
                                  Text(tr('loading_itinerary'), style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
                                ],
                              ),
                            ),
                          ),
                        ] else ...[
                          ..._buildTourItineraryCards(b, tr),
                          ..._buildTransportScheduleCards(b, tr),
                        ],

                        const SizedBox(height: 12),
                        Card(
                          color: AppColors.softSection,
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              children: [
                                if (b.discountAmount > 0)
                                  _row('${tr('promo_discount')} (${b.promoCode})', '-${AppHelpers.formatPrice(b.discountAmount)}'),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(tr('total_paid_due'), style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: AppColors.primary)),
                                    Text(
                                      AppHelpers.formatPrice(b.totalAmount),
                                      style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 20, color: AppColors.secondaryDark),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
      ),
    );
  }

  List<Widget> _buildTourItineraryCards(BookingModel booking, String Function(String) tr) {
    final widgets = <Widget>[];
    final seenTourIds = <int>{};

    for (var i = 0; i < booking.details.length; i++) {
      final tour = _toursByDetailIndex[i];
      if (tour == null || !seenTourIds.add(tour.tourId)) continue;
      final detail = booking.details[i];
      final startDate = detail.departureDate ?? booking.serviceStartDate;
      final endDate = detail.returnDate ??
          (startDate != null && tour.durationDays > 1
              ? startDate.add(Duration(days: tour.durationDays - 1))
              : startDate);

      widgets.add(const SizedBox(height: 12));
      widgets.add(
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(tr('trip_schedule_itinerary'), style: AppTheme.eyebrow()),
                    ),
                    if (tour.displayDuration.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.secondaryLight,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Text(
                          tour.displayDuration,
                          style: const TextStyle(
                            color: AppColors.secondaryDark,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(tour.tourName, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15.5, color: AppColors.primary)),
                if (tour.departureLocationName.isNotEmpty || tour.destinationLocationName.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    '${tour.departureLocationName.isNotEmpty ? tour.departureLocationName : tr('vietnam')} → ${tour.destinationLocationName}',
                    style: const TextStyle(color: AppColors.secondaryDark, fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                ],
                if (startDate != null) ...[
                  const SizedBox(height: 8),
                  _row(
                    tr('start_date'),
                    endDate != null && endDate != startDate
                        ? '${AppHelpers.formatDate(startDate)} → ${AppHelpers.formatDate(endDate)}'
                        : AppHelpers.formatDate(startDate),
                  ),
                ],
                if (tour.itineraries.isNotEmpty) ...[
                  const Divider(height: 18),
                  Text(tr('day_itinerary'), style: AppTheme.eyebrow()),
                  const SizedBox(height: 8),
                  ...tour.itineraries.asMap().entries.map((entry) {
                    final idx = entry.key;
                    final day = entry.value;
                    final dayDate = startDate?.add(Duration(days: day.dayNumber - 1));
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      decoration: BoxDecoration(
                        color: AppColors.softSection,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Theme(
                        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                        child: ExpansionTile(
                          initiallyExpanded: idx == 0,
                          tilePadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                          childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                          title: Text(
                            'Day ${day.dayNumber}${dayDate != null ? " (${AppHelpers.formatDate(dayDate, pattern: 'MMM dd')})" : ""}: ${day.title}',
                            style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary, fontSize: 13.5),
                          ),
                          subtitle: day.mealsIncluded.isNotEmpty
                              ? Text(
                                  '${tr('meals_label')}: ${day.mealsIncluded}',
                                  style: const TextStyle(fontSize: 11.5, color: AppColors.secondaryDark),
                                )
                              : null,
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                day.description,
                                style: const TextStyle(color: AppColors.text, fontSize: 13, height: 1.5),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
                if (tour.includedServices.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(tr('inclusions'), style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary, fontSize: 13.5)),
                  const SizedBox(height: 4),
                  Text(tour.includedServices, style: const TextStyle(fontSize: 12.5, height: 1.45, color: AppColors.text)),
                ],
                const SizedBox(height: 12),
                AppButton(
                  label: tr('view_full_tour'),
                  icon: Icons.map_outlined,
                  height: 40,
                  variant: AppButtonVariant.outline,
                  onPressed: () => Navigator.pushNamed(
                    context,
                    AppRoutes.tourDetail,
                    arguments: tour.tourId,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
    return widgets;
  }

  List<Widget> _buildTransportScheduleCards(BookingModel booking, String Function(String) tr) {
    final widgets = <Widget>[];
    final seenScheduleIds = <int>{};

    for (var i = 0; i < booking.details.length; i++) {
      final sched = _schedulesByDetailIndex[i];
      if (sched == null || !seenScheduleIds.add(sched.scheduleId)) continue;

      widgets.add(const SizedBox(height: 12));
      widgets.add(
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tr('trip_schedule_itinerary'), style: AppTheme.eyebrow()),
                const SizedBox(height: 8),
                Text(
                  '${sched.vehicleName} (${sched.vehicleType})',
                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: AppColors.primary),
                ),
                const SizedBox(height: 4),
                Text(
                  sched.routeTitle,
                  style: const TextStyle(color: AppColors.secondaryDark, fontSize: 13, fontWeight: FontWeight.w600),
                ),
                const Divider(height: 18),
                _row(tr('start_date'), AppHelpers.formatDate(sched.departureDate)),
                if (sched.departureTime.isNotEmpty)
                  _row(
                    tr('departure_time_label'),
                    sched.arrivalTime.isNotEmpty ? '${sched.departureTime} → ${sched.arrivalTime}' : sched.departureTime,
                  ),
                if (sched.pickupPoint.isNotEmpty) _row(tr('pickup_point_label'), sched.pickupPoint),
                if (sched.dropoffPoint.isNotEmpty) _row(tr('dropoff_point_label'), sched.dropoffPoint),
                if (sched.policy.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(sched.policy, style: const TextStyle(color: AppColors.textMuted, fontSize: 12.5, height: 1.45)),
                ],
              ],
            ),
          ),
        ),
      );
    }
    return widgets;
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(label, style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
          ),
          Expanded(
            child: Text(
              value.isNotEmpty ? value : '—',
              style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.primary, fontSize: 13.5),
            ),
          ),
        ],
      ),
    );
  }
}
