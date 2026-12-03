import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/route_names.dart';
import '../../../app/theme.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/utils/helpers.dart';
import '../../../models/service_provider.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/error_state_widget.dart';
import '../../../shared/widgets/loading_widget.dart';
import '../../../shared/widgets/network_image_view.dart';
import '../../../shared/widgets/rating_stars.dart';
import '../providers/services_provider.dart';

class ServiceDetailScreen extends StatefulWidget {
  const ServiceDetailScreen({super.key, required this.providerId});

  final int providerId;

  @override
  State<ServiceDetailScreen> createState() => _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends State<ServiceDetailScreen> {
  late Future<ServiceProviderModel> _future;
  DateTime _checkIn = DateTime.now().add(const Duration(days: 1));
  DateTime _checkOut = DateTime.now().add(const Duration(days: 3));
  List<ServiceItemModel>? _liveRooms;
  bool _checkingRooms = false;

  @override
  void initState() {
    super.initState();
    _future = context.read<ServicesProvider>().loadProviderDetail(widget.providerId);
  }

  Future<void> _pickDates() async {
    final range = await showDateRangePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      initialDateRange: DateTimeRange(start: _checkIn, end: _checkOut),
    );
    if (range == null || !mounted) return;
    setState(() {
      _checkIn = range.start;
      _checkOut = range.end.isAfter(range.start) ? range.end : range.start.add(const Duration(days: 1));
      _checkingRooms = true;
    });
    try {
      final rooms = await context.read<ServicesProvider>().checkAvailableRooms(
            providerId: widget.providerId,
            checkIn: AppHelpers.formatApiDate(_checkIn),
            checkOut: AppHelpers.formatApiDate(_checkOut),
          );
      if (mounted) setState(() => _liveRooms = rooms);
    } catch (_) {
    } finally {
      if (mounted) setState(() => _checkingRooms = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    return Scaffold(
      appBar: AppBar(title: Text(tr('property_details_title'))),
      body: FutureBuilder<ServiceProviderModel>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return LoadingWidget(message: tr('loading_property_detail'));
          }
          if (snapshot.hasError || !snapshot.hasData) {
            return ErrorStateWidget(
              message: snapshot.error?.toString() ?? 'Could not load property.',
              onRetry: () => setState(() {
                _future = context.read<ServicesProvider>().loadProviderDetail(widget.providerId);
              }),
            );
          }

          final provider = snapshot.data!;
          final rooms = _liveRooms ?? provider.serviceItems;

          return ListView(
            padding: const EdgeInsets.only(bottom: 32),
            children: [
              NetworkImageView(url: provider.resolvedThumbnail, height: 230, width: double.infinity),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.secondaryLight,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Text(
                            provider.serviceType,
                            style: const TextStyle(color: AppColors.secondaryDark, fontWeight: FontWeight.w700, fontSize: 12),
                          ),
                        ),
                        const SizedBox(width: 8),
                        RatingStars(rating: provider.starRating.toDouble(), size: 16),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(provider.providerName, style: AppTheme.editorialHeading(fontSize: 24)),
                    if (provider.address.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined, size: 16, color: AppColors.textMuted),
                          const SizedBox(width: 4),
                          Expanded(child: Text(provider.address, style: const TextStyle(color: AppColors.textMuted, fontSize: 13.5))),
                        ],
                      ),
                    ],
                    const SizedBox(height: 16),

                    // Date Picker / Live Availability Card
                    Card(
                      color: AppColors.softSection,
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(tr('check_live_availability'), style: AppTheme.eyebrow()),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    '${AppHelpers.formatDate(_checkIn, pattern: "MMM dd")} → ${AppHelpers.formatDate(_checkOut, pattern: "MMM dd, yyyy")}',
                                    style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary),
                                  ),
                                ),
                                TextButton.icon(
                                  onPressed: _pickDates,
                                  icon: const Icon(Icons.calendar_today_outlined, size: 16),
                                  label: Text(tr('change_dates')),
                                ),
                              ],
                            ),
                            if (_checkingRooms)
                              const LinearProgressIndicator(color: AppColors.secondary),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Overview
                    if (provider.detailedDescription.isNotEmpty || provider.shortIntro.isNotEmpty) ...[
                      Text(tr('overview'), style: AppTheme.eyebrow()),
                      const SizedBox(height: 6),
                      Text(
                        provider.detailedDescription.isNotEmpty ? provider.detailedDescription : provider.shortIntro,
                        style: const TextStyle(color: AppColors.text, fontSize: 14, height: 1.55),
                      ),
                      const SizedBox(height: 18),
                    ],

                    // Amenities
                    if (provider.amenities.isNotEmpty) ...[
                      Text(tr('amenities_upper'), style: AppTheme.eyebrow()),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: provider.amenities.map((a) {
                          return Chip(
                            backgroundColor: AppColors.softSection,
                            side: const BorderSide(color: AppColors.border),
                            avatar: const Icon(Icons.check_circle_outline, size: 16, color: AppColors.secondaryDark),
                            label: Text(
                              a,
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.text,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 18),
                    ],

                    // Rooms / Tables Inventory
                    Text(tr('available_rooms_upper'), style: AppTheme.eyebrow()),
                    const SizedBox(height: 10),
                    if (rooms.isEmpty)
                      Text(tr('no_rooms_listed'), style: const TextStyle(color: AppColors.textMuted))
                    else
                      ...rooms.map((room) {
                        final available = room.isAvailable && room.availableRooms > 0;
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
                                      Expanded(
                                        child: Text(
                                          room.itemName,
                                          style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary, fontSize: 15.5),
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                        decoration: BoxDecoration(
                                          color: available ? AppColors.successBg : AppColors.errorBg,
                                          borderRadius: BorderRadius.circular(50),
                                        ),
                                        child: Text(
                                          available ? '${room.availableRooms} ${tr('left_suffix')}' : tr('sold_out'),
                                          style: TextStyle(
                                            color: available ? AppColors.success : AppColors.error,
                                            fontSize: 11.5,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  if (room.description.isNotEmpty) ...[
                                    const SizedBox(height: 4),
                                    Text(room.description, style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
                                  ],
                                  const SizedBox(height: 8),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text('${tr('up_to_guests')} ${room.capacity} ${tr('guests_unit')}', style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
                                          Text(
                                            '${AppHelpers.formatPrice(room.basePrice)} / ${tr('per_night')}',
                                            style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.secondaryDark, fontSize: 16),
                                          ),
                                        ],
                                      ),
                                      AppButton(
                                        label: tr('book_now'),
                                        fullWidth: false,
                                        height: 40,
                                        pill: true,
                                        onPressed: available
                                            ? () => Navigator.pushNamed(
                                                  context,
                                                  AppRoutes.booking,
                                                  arguments: {
                                                    'type': 'HOTEL',
                                                    'provider': provider,
                                                    'serviceItem': room,
                                                    'checkIn': _checkIn,
                                                    'checkOut': _checkOut,
                                                  },
                                                )
                                            : null,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),

                    if (provider.checkInOutPolicy.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(tr('property_policies'), style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary)),
                              const SizedBox(height: 6),
                              Text(provider.checkInOutPolicy, style: const TextStyle(fontSize: 13, height: 1.45)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}