import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/route_names.dart';
import '../../../app/theme.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/utils/validators.dart';
import '../../../models/booking.dart';
import '../../../models/promotion.dart';
import '../../../models/service_provider.dart';
import '../../../models/tour.dart';
import '../../../models/transport.dart';
import '../../../models/user.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../auth/providers/auth_provider.dart';
import '../providers/booking_provider.dart';
import 'paypal_webview_screen.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key, this.args});

  final Map<String, dynamic>? args;

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  final _promoCtrl = TextEditingController();

  late String _bookingType; // TOUR, HOTEL, TRANSPORT
  TourModel? _tour;
  TourDeparture? _departure;
  ServiceProviderModel? _provider;
  ServiceItemModel? _serviceItem;
  TransportSchedule? _schedule;

  DateTime _startDate = DateTime.now().add(const Duration(days: 1));
  DateTime _checkOutDate = DateTime.now().add(const Duration(days: 3));
  int _quantity = 1;
  String _paymentMethod = 'PAYPAL';

  PromoCheckResult? _appliedPromo;
  bool _checkingPromo = false;

  // Confirmation & Hold Timer State
  BookingModel? _createdBooking;
  PayPalOrderResponse? _paypalOrder;
  Timer? _holdTimer;
  int _holdSeconds = 300;
  bool _paymentCompleted = false;

  AuthProvider? _authProvider;
  String? _prefilledUserKey;

  @override
  void initState() {
    super.initState();
    final args = widget.args ?? const {};
    _bookingType = (args['type'] ?? 'TOUR').toString().toUpperCase();
    _tour = args['tour'] as TourModel?;
    _departure = args['departure'] as TourDeparture?;
    _provider = args['provider'] as ServiceProviderModel?;
    _serviceItem = args['serviceItem'] as ServiceItemModel?;
    _schedule = args['schedule'] as TransportSchedule?;

    if (args['checkIn'] is DateTime) _startDate = args['checkIn'] as DateTime;
    if (args['checkOut'] is DateTime) _checkOutDate = args['checkOut'] as DateTime;
    if (_departure?.departureDate != null) _startDate = _departure!.departureDate!;
    if (_schedule?.departureDate != null) _startDate = _schedule!.departureDate!;
    if (args['promoCode'] is String) _promoCtrl.text = args['promoCode'] as String;

    _authProvider = context.read<AuthProvider>();
    _authProvider?.addListener(_onAuthChanged);
    _prefillFromUser(_authProvider?.user);
  }

  void _onAuthChanged() {
    if (!mounted) return;
    _prefillFromUser(_authProvider?.user);
  }

  void _prefillFromUser(User? user) {
    if (user == null) {
      _prefilledUserKey = null;
      return;
    }
    final key = '${user.username}|${user.email}';
    if (_prefilledUserKey == key) return;
    _prefilledUserKey = key;
    if (user.fullName.isNotEmpty) _nameCtrl.text = user.fullName;
    if (user.phone.isNotEmpty) _phoneCtrl.text = user.phone;
    if (user.email.isNotEmpty) _emailCtrl.text = user.email;
  }

  @override
  void dispose() {
    _authProvider?.removeListener(_onAuthChanged);
    _holdTimer?.cancel();
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    _notesCtrl.dispose();
    _promoCtrl.dispose();
    super.dispose();
  }

  int get _nights {
    if (_bookingType != 'HOTEL') return 1;
    final diff = _checkOutDate.difference(_startDate).inDays;
    return diff > 0 ? diff : 1;
  }

  double get _unitPrice {
    if (_bookingType == 'TOUR') {
      return _departure?.priceOverride ?? _tour?.displayPrice ?? 0;
    }
    if (_bookingType == 'HOTEL') {
      return _serviceItem?.basePrice ?? _provider?.minPrice ?? 0;
    }
    return _schedule?.ticketPrice ?? 0;
  }

  double get _subtotal => _unitPrice * _quantity * _nights;
  double get _discount => _appliedPromo?.discountAmount ?? 0;
  double get _grandTotal => (_subtotal - _discount).clamp(0.0, double.infinity);

  String get _summaryTitle {
    if (_bookingType == 'TOUR') return _tour?.tourName ?? 'Guided Tour Booking';
    if (_bookingType == 'HOTEL') {
      return '${_provider?.providerName ?? "Hotel"} — ${_serviceItem?.itemName ?? "Room"}';
    }
    return _schedule != null ? '${_schedule!.vehicleName} (${_schedule!.routeTitle})' : 'Transport Ticket';
  }

  Future<void> _applyPromo() async {
    final code = _promoCtrl.text.trim();
    if (code.isEmpty) return;
    setState(() => _checkingPromo = true);
    final res = await context.read<BookingProvider>().validatePromo(
          promoCode: code,
          orderAmount: _subtotal,
          targetType: _bookingType,
        );
    if (!mounted) return;
    setState(() {
      _checkingPromo = false;
      if (res != null && res.isValid) {
        _appliedPromo = res;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          res != null && res.isValid
              ? 'Promo applied! Saved ${AppHelpers.formatPrice(res.discountAmount)}'
              : (context.read<BookingProvider>().error ?? 'Invalid or inapplicable promo code.'),
        ),
      ),
    );
  }

  void _startHoldTimer(int seconds) {
    _holdTimer?.cancel();
    _holdSeconds = seconds;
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

  Future<void> _submitBooking() async {
    if (!_formKey.currentState!.validate()) return;

    final isPastBooking = (_bookingType == 'TOUR' && (_departure == null || _departure!.isPast)) ||
        (_bookingType == 'TRANSPORT' && (_schedule == null || _schedule!.isPast)) ||
        AppHelpers.isDateInPast(_startDate);
    if (isPastBooking) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.tr('past_date_blocked'))),
      );
      return;
    }

    final detail = <String, dynamic>{
      'quantity': _quantity,
    };

    if (_bookingType == 'TOUR') {
      detail['serviceCategory'] = 'TOUR';
      if (_departure != null) detail['departureId'] = _departure!.departureId;
    } else if (_bookingType == 'HOTEL') {
      detail['serviceCategory'] = 'HOTEL_ROOM';
      if (_serviceItem != null) detail['serviceItemId'] = _serviceItem!.itemId;
      detail['checkInDate'] = AppHelpers.formatApiDate(_startDate);
      detail['checkOutDate'] = AppHelpers.formatApiDate(_checkOutDate);
    } else {
      detail['serviceCategory'] = 'TRANSPORT_TICKET';
      if (_schedule != null) detail['scheduleId'] = _schedule!.scheduleId;
    }

    final payload = {
      'customerName': _nameCtrl.text.trim(),
      'customerPhone': _phoneCtrl.text.trim(),
      'customerEmail': _emailCtrl.text.trim(),
      'bookingType': _bookingType,
      'serviceStartDate': AppHelpers.formatApiDate(_startDate),
      'paymentMethod': _paymentMethod,
      'notes': _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
      'promoCode': _appliedPromo?.promoCode,
      'details': [detail],
    };

    final provider = context.read<BookingProvider>();
    final created = await provider.createBooking(payload);
    if (!mounted) return;
    if (created != null) {
      setState(() => _createdBooking = created);
      _startHoldTimer(created.holdSecondsRemaining);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(provider.error ?? 'Could not create booking.')),
      );
    }
  }

  Future<void> _startPayPal() async {
    if (_createdBooking == null) return;
    final provider = context.read<BookingProvider>();
    final order = await provider.createPayPalOrder(_createdBooking!.bookingCode);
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
        await _capturePayPal();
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

  Future<void> _capturePayPal() async {
    if (_createdBooking == null || _paypalOrder == null) return;
    final provider = context.read<BookingProvider>();
    final ok = await provider.capturePayPalOrder(
      paypalOrderId: _paypalOrder!.paypalOrderId,
      bookingCode: _createdBooking!.bookingCode,
    );
    if (!mounted) return;
    if (ok) {
      _holdTimer?.cancel();
      setState(() => _paymentCompleted = true);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Payment verified! Your booking is confirmed.')),
      );
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.myBookings,
        (route) => route.isFirst,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(provider.error ?? 'Payment not yet completed.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bookingProvider = context.watch<BookingProvider>();
    final auth = context.watch<AuthProvider>();
    final tr = context.tr;

    return PopScope(
      canPop: !_paymentCompleted,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: !_paymentCompleted,
          title: Text(_createdBooking == null ? tr('complete_booking') : tr('booking_confirmation')),
        ),
        body: _createdBooking != null
            ? _buildConfirmationView(bookingProvider, tr)
            : _buildCheckoutForm(bookingProvider, auth, tr),
      ),
    );
  }

  Widget _buildCheckoutForm(BookingProvider provider, AuthProvider auth, String Function(String) tr) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (!auth.isAuthenticated) ...[
            Card(
              color: AppColors.primaryLight,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline_rounded, color: AppColors.primary),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        tr('sign_in_booking_banner'),
                        style: const TextStyle(fontSize: 12.5, color: AppColors.primary),
                      ),
                    ),
                    TextButton(
                      onPressed: () async {
                        await Navigator.pushNamed(context, AppRoutes.login);
                        if (!mounted) return;
                        _prefillFromUser(_authProvider?.user);
                      },
                      child: Text(tr('sign_in')),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],

          // Step 1: Service & Quantity
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(tr('step_1_service'), style: AppTheme.eyebrow()),
                  const SizedBox(height: 6),
                  Text(_summaryTitle, style: AppTheme.editorialHeading(fontSize: 18)),
                  const SizedBox(height: 6),
                  Text(
                    _bookingType == 'HOTEL'
                        ? '${AppHelpers.formatDate(_startDate)} → ${AppHelpers.formatDate(_checkOutDate)} ($_nights ${tr('nights_label')})'
                        : '${tr('start_date')}: ${AppHelpers.formatDate(_startDate)}',
                    style: const TextStyle(color: AppColors.textMuted, fontSize: 13),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _bookingType == 'HOTEL' ? tr('rooms_label') : tr('guests_tickets_label'),
                        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14.5),
                      ),
                      Row(
                        children: [
                          IconButton.outlined(
                            onPressed: _quantity > 1 ? () => setState(() => _quantity--) : null,
                            icon: const Icon(Icons.remove, size: 18),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            child: Text('$_quantity', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                          ),
                          IconButton.outlined(
                            onPressed: _quantity < 20 ? () => setState(() => _quantity++) : null,
                            icon: const Icon(Icons.add, size: 18),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Step 2: Traveler Contact
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(tr('step_2_contact'), style: AppTheme.eyebrow()),
                  const SizedBox(height: 12),
                  AppTextField(
                    controller: _nameCtrl,
                    label: tr('full_name'),
                    prefixIcon: Icons.person_outline_rounded,
                    validator: (v) => Validators.requiredField(v, label: tr('full_name')),
                  ),
                  const SizedBox(height: 12),
                  AppTextField(
                    controller: _phoneCtrl,
                    label: tr('phone_number'),
                    prefixIcon: Icons.phone_outlined,
                    keyboardType: TextInputType.phone,
                    validator: (v) => Validators.phone(v, required: true),
                  ),
                  const SizedBox(height: 12),
                  AppTextField(
                    controller: _emailCtrl,
                    label: tr('email_address'),
                    prefixIcon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    validator: Validators.email,
                  ),
                  const SizedBox(height: 12),
                  AppTextField(
                    controller: _notesCtrl,
                    label: tr('special_requests'),
                    maxLines: 2,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Step 3: Payment Method & Promo
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(tr('step_3_payment'), style: AppTheme.eyebrow()),
                  const SizedBox(height: 10),
                  RadioGroup<String>(
                    groupValue: _paymentMethod,
                    onChanged: (v) {
                      if (v != null) setState(() => _paymentMethod = v);
                    },
                    child: Column(
                      children: [
                        RadioListTile<String>(
                          contentPadding: EdgeInsets.zero,
                          value: 'PAYPAL',
                          activeColor: AppColors.secondary,
                          title: Text(tr('paypal_title'), style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                          subtitle: Text(tr('paypal_subtitle'), style: const TextStyle(fontSize: 12)),
                        ),
                        RadioListTile<String>(
                          contentPadding: EdgeInsets.zero,
                          value: 'CASH',
                          activeColor: AppColors.secondary,
                          title: Text(tr('cash_title'), style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                          subtitle: Text(tr('cash_subtitle'), style: const TextStyle(fontSize: 12)),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _promoCtrl,
                          textCapitalization: TextCapitalization.characters,
                          decoration: InputDecoration(
                            labelText: tr('promo_code'),
                            isDense: true,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: _checkingPromo ? null : _applyPromo,
                        style: ElevatedButton.styleFrom(backgroundColor: AppColors.secondary),
                        child: _checkingPromo
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                              )
                            : Text(tr('apply')),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Price Summary
          Card(
            color: AppColors.softSection,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _priceRow(tr('rate_label'), '${AppHelpers.formatPrice(_unitPrice)} × $_quantity${_nights > 1 ? " × $_nights ${tr('nights_label')}" : ""}'),
                  const SizedBox(height: 6),
                  _priceRow(tr('subtotal_label'), AppHelpers.formatPrice(_subtotal)),
                  if (_discount > 0) ...[
                    const SizedBox(height: 6),
                    _priceRow('${tr('promo_discount')} (${_appliedPromo!.promoCode})', '-${AppHelpers.formatPrice(_discount)}', highlight: true),
                  ],
                  const Divider(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(tr('grand_total'), style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: AppColors.primary)),
                      Text(
                        AppHelpers.formatPrice(_grandTotal),
                        style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 20, color: AppColors.secondaryDark),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          AppButton(
            label: tr('confirm_reservation'),
            icon: Icons.lock_outline_rounded,
            isLoading: provider.isSubmitting,
            onPressed: _submitBooking,
          ),
          const SizedBox(height: 28),
        ],
      ),
    );
  }

  Widget _buildConfirmationView(BookingProvider provider, String Function(String) tr) {
    final booking = _createdBooking!;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (_paymentMethod == 'PAYPAL' && !_paymentCompleted && booking.isPending) ...[
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: _holdSeconds > 0 ? AppColors.accentLight : AppColors.errorBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: _holdSeconds > 0 ? AppColors.accent : AppColors.error),
            ),
            child: Row(
              children: [
                Icon(
                  _holdSeconds > 0 ? Icons.timer_outlined : Icons.timer_off_outlined,
                  color: _holdSeconds > 0 ? AppColors.accentDark : AppColors.error,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _holdSeconds > 0 ? tr('reservation_held') : tr('hold_expired'),
                        style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary, fontSize: 15),
                      ),
                      Text(
                        _holdSeconds > 0
                            ? '${tr('complete_payment_within')} ${AppHelpers.formatHoldTimer(_holdSeconds)}'
                            : tr('create_new_reservation'),
                        style: const TextStyle(fontSize: 13, color: AppColors.text),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
        ],
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tr('booking_reference'), style: AppTheme.eyebrow()),
                const SizedBox(height: 4),
                Text(booking.bookingCode, style: AppTheme.editorialHeading(fontSize: 22)),
                const Divider(height: 20),
                _priceRow(tr('traveler_label'), booking.customerName),
                const SizedBox(height: 6),
                _priceRow(tr('status_label'), '${booking.bookingStatus} • ${booking.paymentStatus}'),
                const SizedBox(height: 6),
                _priceRow(tr('total_amount'), AppHelpers.formatPrice(booking.totalAmount), highlight: true),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        if (_paymentMethod == 'PAYPAL' && !_paymentCompleted && booking.isPending) ...[
          if (_paypalOrder == null)
            AppButton(
              label: tr('proceed_paypal'),
              icon: Icons.payment_rounded,
              variant: AppButtonVariant.secondary,
              isLoading: provider.isSubmitting,
              onPressed: _holdSeconds > 0 ? _startPayPal : null,
            )
          else ...[
            AppButton(
              label: tr('confirm_verify_paypal'),
              icon: Icons.verified_rounded,
              variant: AppButtonVariant.secondary,
              isLoading: provider.isSubmitting,
              onPressed: _capturePayPal,
            ),
            const SizedBox(height: 10),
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
                  await _capturePayPal();
                }
              },
            ),
          ],
          const SizedBox(height: 10),
        ],
        AppButton(
          label: (_paymentMethod == 'PAYPAL' && !_paymentCompleted && booking.isPending)
              ? tr('view_booking_details')
              : tr('view_digital_voucher'),
          icon: Icons.confirmation_number_outlined,
          variant: AppButtonVariant.outline,
          onPressed: () async {
            if (_paymentMethod == 'PAYPAL' && !_paymentCompleted && booking.isPending) {
              final result = await Navigator.pushNamed(
                context,
                AppRoutes.voucher,
                arguments: booking.bookingCode,
              );
              if (!mounted) return;
              if (result == 'paid') {
                _holdTimer?.cancel();
                setState(() => _paymentCompleted = true);
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.myBookings,
                  (route) => route.isFirst,
                );
              } else if (result == 'cancelled') {
                _holdTimer?.cancel();
                Navigator.pop(context);
              }
            } else {
              Navigator.pushReplacementNamed(
                context,
                AppRoutes.voucher,
                arguments: booking.bookingCode,
              );
            }
          },
        ),
      ],
    );
  }

  Widget _priceRow(String label, String value, {bool highlight = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: AppColors.textMuted, fontSize: 13.5)),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 14,
              color: highlight ? AppColors.secondaryDark : AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}