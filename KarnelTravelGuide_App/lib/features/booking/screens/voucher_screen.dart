import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../../app/theme.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/utils/helpers.dart';
import '../../../models/booking.dart';
import '../../../shared/widgets/error_state_widget.dart';
import '../../../shared/widgets/loading_widget.dart';
import '../providers/booking_provider.dart';

class VoucherScreen extends StatefulWidget {
  const VoucherScreen({super.key, required this.bookingCode});

  final String bookingCode;

  @override
  State<VoucherScreen> createState() => _VoucherScreenState();
}

class _VoucherScreenState extends State<VoucherScreen> {
  late Future<BookingModel> _future;

  @override
  void initState() {
    super.initState();
    _future = context.read<BookingProvider>().getBookingByCode(widget.bookingCode);
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    return Scaffold(
      appBar: AppBar(title: Text(tr('digital_evoucher_title'))),
      body: FutureBuilder<BookingModel>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return LoadingWidget(message: tr('loading_evoucher'));
          }
          if (snapshot.hasError || !snapshot.hasData) {
            return ErrorStateWidget(
              message: snapshot.error?.toString() ?? 'Booking voucher not found.',
              onRetry: () => setState(() {
                _future = context.read<BookingProvider>().getBookingByCode(widget.bookingCode);
              }),
            );
          }

          final b = snapshot.data!;
          return ListView(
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
                        Text(tr('official_evoucher'), style: AppTheme.eyebrow(color: const Color(0xFFA6E9DF))),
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
                        ...b.details.map((d) => Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(d.itemName, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary)),
                                        Text('${d.serviceCategory} • Qty ${d.quantity}', style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
                                      ],
                                    ),
                                  ),
                                  Text(AppHelpers.formatPrice(d.subtotal), style: const TextStyle(fontWeight: FontWeight.w700)),
                                ],
                              ),
                            )),
                      ],
                    ),
                  ),
                ),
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
          );
        },
      ),
    );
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
