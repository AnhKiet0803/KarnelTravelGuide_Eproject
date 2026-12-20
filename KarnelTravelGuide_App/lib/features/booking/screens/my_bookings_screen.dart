import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/route_names.dart';
import '../../../app/theme.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/utils/helpers.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/empty_state_widget.dart';
import '../../../shared/widgets/error_state_widget.dart';
import '../../../shared/widgets/loading_widget.dart';
import '../../../shared/widgets/pagination_bar.dart';
import '../../auth/providers/auth_provider.dart';
import '../providers/booking_provider.dart';

class MyBookingsScreen extends StatefulWidget {
  const MyBookingsScreen({super.key, this.embedded = false});

  final bool embedded;

  @override
  State<MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen> {
  static const int _pageSize = 8;
  static const _tabs = ['ALL', 'CONFIRMED', 'PENDING', 'CANCELLED'];
  final _lookupCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  int _currentPage = 1;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (context.read<AuthProvider>().isAuthenticated) {
        context.read<BookingProvider>().loadMyBookings();
      }
    });
  }

  @override
  void dispose() {
    _lookupCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  Future<void> _openBookingDetails(String bookingCode) async {
    final bookingProvider = context.read<BookingProvider>();
    final isAuthenticated = context.read<AuthProvider>().isAuthenticated;
    await Navigator.pushNamed(
      context,
      AppRoutes.voucher,
      arguments: bookingCode,
    );
    if (mounted && isAuthenticated) {
      bookingProvider.loadMyBookings();
    }
  }

  void _lookupVoucher() {
    final code = _lookupCtrl.text.trim();
    if (code.isEmpty) return;
    _openBookingDetails(code);
  }

  Future<void> _showCancelDialog(String bookingCode) async {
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
            bookingCode,
            reasonCtrl.text.trim().isEmpty ? 'Cancelled by traveler' : reasonCtrl.text.trim(),
          );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(ok ? tr('booking_cancelled') : (context.read<BookingProvider>().error ?? 'Error'))),
        );
      }
    }
    reasonCtrl.dispose();
  }

  String _tabLabel(String tab, String Function(String) tr) {
    switch (tab) {
      case 'CONFIRMED':
        return tr('tab_confirmed');
      case 'PENDING':
        return tr('tab_pending');
      case 'CANCELLED':
        return tr('tab_cancelled');
      default:
        return tr('all');
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final provider = context.watch<BookingProvider>();
    final items = provider.filteredBookings;
    final tr = context.tr;

    final body = ListView(
      controller: _scrollCtrl,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 88),
      children: [
        // Quick E-Voucher Lookup (works for guests & signed-in users)
        Card(
          color: AppColors.softSection,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tr('quick_voucher_lookup'), style: AppTheme.eyebrow()),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _lookupCtrl,
                        textCapitalization: TextCapitalization.characters,
                        onSubmitted: (_) => _lookupVoucher(),
                        decoration: InputDecoration(
                          hintText: tr('enter_booking_code'),
                          isDense: true,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: _lookupVoucher,
                      style: ElevatedButton.styleFrom(backgroundColor: AppColors.secondary),
                      child: Text(tr('lookup')),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),

        if (!auth.isAuthenticated)
          EmptyStateWidget(
            icon: Icons.confirmation_number_outlined,
            title: tr('sign_in_bookings_title'),
            subtitle: tr('sign_in_bookings_subtitle'),
            actionLabel: tr('sign_in'),
            onAction: () async {
              final bookingProvider = context.read<BookingProvider>();
              final ok = await Navigator.pushNamed(context, AppRoutes.login);
              if (ok == true && mounted) {
                bookingProvider.loadMyBookings();
              }
            },
          )
        else ...[
          // 4-Card KPI Strip
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 2.1,
            children: [
              _kpi(tr('total_reservations'), '${provider.myBookings.length}'),
              _kpi(tr('confirmed_label'), '${provider.confirmedCount}'),
              _kpi(tr('pending_holds'), '${provider.pendingCount}'),
              _kpi(tr('confirmed_spend'), AppHelpers.formatPrice(provider.confirmedSpend)),
            ],
          ),
          const SizedBox(height: 12),

          // Status Filter Chips
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _tabs.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final tab = _tabs[i];
                final active = provider.statusFilter == tab;
                return ChoiceChip(
                  label: Text(_tabLabel(tab, tr)),
                  selected: active,
                  labelStyle: TextStyle(
                    color: active ? Colors.white : AppColors.text,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) => provider.setStatusFilter(tab),
                );
              },
            ),
          ),
          const SizedBox(height: 12),

          if (provider.isLoadingList)
            LoadingWidget(message: tr('loading_reservations'))
          else if (provider.error != null)
            ErrorStateWidget(message: provider.error!, onRetry: provider.loadMyBookings)
          else if (items.isEmpty)
            EmptyStateWidget(
              icon: Icons.luggage_outlined,
              title: tr('no_bookings_title'),
              subtitle: tr('no_bookings_subtitle'),
              actionLabel: tr('explore_tours'),
              onAction: () => Navigator.pushNamed(context, AppRoutes.tours),
            )
          else ...[
            Builder(
              builder: (context) {
                final totalPages = (items.length / _pageSize).ceil().clamp(1, 9999);
                final safePage = _currentPage.clamp(1, totalPages);
                final start = (safePage - 1) * _pageSize;
                final pageItems = items.skip(start).take(_pageSize).toList();

                return Column(
                  children: [
                    ...pageItems.map((b) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      b.bookingCode,
                                      style: const TextStyle(
                                        fontFamily: 'monospace',
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.primary,
                                        fontSize: 14,
                                      ),
                                    ),
                                    _statusPill(b.bookingStatus, b.isConfirmed, b.isCancelled),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  '${b.bookingType} • ${AppHelpers.formatDate(b.serviceStartDate)}',
                                  style: const TextStyle(color: AppColors.textMuted, fontSize: 12.5),
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      AppHelpers.formatPrice(b.totalAmount),
                                      style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.secondaryDark, fontSize: 16),
                                    ),
                                    Text(
                                      b.paymentStatus,
                                      style: const TextStyle(color: AppColors.textMuted, fontSize: 12, fontWeight: FontWeight.w600),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  children: [
                                    if (b.canContinuePayPalPayment) ...[
                                      Expanded(
                                        child: AppButton(
                                          label: tr('pay_now'),
                                          height: 38,
                                          variant: AppButtonVariant.secondary,
                                          onPressed: () => _openBookingDetails(b.bookingCode),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      AppButton(
                                        label: tr('details'),
                                        fullWidth: false,
                                        height: 38,
                                        variant: AppButtonVariant.outline,
                                        onPressed: () => _openBookingDetails(b.bookingCode),
                                      ),
                                    ] else
                                      Expanded(
                                        child: AppButton(
                                          label: b.hasIssuedVoucher
                                              ? tr('view_booking_voucher')
                                              : tr('view_booking_details'),
                                          height: 38,
                                          variant: AppButtonVariant.outline,
                                          onPressed: () => _openBookingDetails(b.bookingCode),
                                        ),
                                      ),
                                    if (b.isPending) ...[
                                      const SizedBox(width: 8),
                                      AppButton(
                                        label: tr('cancel'),
                                        fullWidth: false,
                                        height: 38,
                                        variant: AppButtonVariant.danger,
                                        onPressed: () => _showCancelDialog(b.bookingCode),
                                      ),
                                    ],
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                    PaginationBar(
                      currentPage: safePage,
                      totalItems: items.length,
                      pageSize: _pageSize,
                      onPageChanged: (page) {
                        setState(() => _currentPage = page);
                        if (_scrollCtrl.hasClients) {
                          _scrollCtrl.animateTo(0, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
                        }
                      },
                    ),
                  ],
                );
              },
            ),
          ],
        ],
      ],
    );

    if (widget.embedded) return body;
    return Scaffold(appBar: AppBar(title: Text(tr('title_bookings'))), body: body);
  }

  Widget _kpi(String label, String value) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(value, style: AppTheme.editorialHeading(fontSize: 18, color: AppColors.primary)),
            const SizedBox(height: 2),
            Text(label, style: const TextStyle(color: AppColors.textMuted, fontSize: 11.5)),
          ],
        ),
      ),
    );
  }

  Widget _statusPill(String status, bool confirmed, bool cancelled) {
    final bg = confirmed
        ? AppColors.successBg
        : cancelled
            ? AppColors.errorBg
            : AppColors.accentLight;
    final fg = confirmed
        ? AppColors.success
        : cancelled
            ? AppColors.error
            : AppColors.accentDark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(50)),
      child: Text(status, style: TextStyle(color: fg, fontWeight: FontWeight.w700, fontSize: 11)),
    );
  }
}
