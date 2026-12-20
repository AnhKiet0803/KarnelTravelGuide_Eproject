import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/route_names.dart';
import '../../../app/theme.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/utils/helpers.dart';
import '../../../models/tour.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/error_state_widget.dart';
import '../../../shared/widgets/loading_widget.dart';
import '../../../shared/widgets/network_image_view.dart';
import '../providers/tours_provider.dart';

class TourDetailScreen extends StatefulWidget {
  const TourDetailScreen({super.key, required this.tourId});

  final int tourId;

  @override
  State<TourDetailScreen> createState() => _TourDetailScreenState();
}

class _TourDetailScreenState extends State<TourDetailScreen> {
  late Future<TourModel> _future;
  TourDeparture? _selectedDeparture;

  @override
  void initState() {
    super.initState();
    _future = context.read<ToursProvider>().loadTourDetail(widget.tourId);
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    return Scaffold(
      appBar: AppBar(title: Text(tr('tour_details_title'))),
      body: FutureBuilder<TourModel>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return LoadingWidget(message: tr('loading_tour_detail'));
          }
          if (snapshot.hasError || !snapshot.hasData) {
            return ErrorStateWidget(
              message: snapshot.error?.toString() ?? 'Could not load tour details.',
              onRetry: () => setState(() {
                _future = context.read<ToursProvider>().loadTourDetail(widget.tourId);
              }),
            );
          }

          final tour = snapshot.data!;
          final upcomingDepartures = tour.upcomingDepartures;
          final validSelected = _selectedDeparture != null &&
                  upcomingDepartures.any((d) => d.departureId == _selectedDeparture!.departureId)
              ? _selectedDeparture
              : null;
          final activeDeparture = validSelected ??
              (upcomingDepartures.isNotEmpty ? upcomingDepartures.first : null);
          final unitPrice = activeDeparture?.priceOverride ?? tour.displayPrice;

          return Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.only(bottom: 24),
                  children: [
                    NetworkImageView(url: tour.resolvedThumbnail, height: 230, width: double.infinity),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: [
                              _chip(tour.displayDuration, AppColors.secondaryLight, AppColors.secondaryDark),
                              if (tour.tourCode.isNotEmpty)
                                _chip(tour.tourCode, AppColors.primaryLight, AppColors.primary),
                              _chip(tr('certified_5'), AppColors.accentLight, AppColors.accentDark),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(tour.tourName, style: AppTheme.editorialHeading(fontSize: 24)),
                          const SizedBox(height: 6),
                          Text(
                            '${tr('from')} ${tour.departureLocationName.isNotEmpty ? tour.departureLocationName : tr('vietnam')} → ${tour.destinationLocationName}',
                            style: const TextStyle(color: AppColors.textMuted, fontSize: 13.5),
                          ),
                          const SizedBox(height: 16),

                          // Overview
                          Text(tr('overview'), style: AppTheme.eyebrow()),
                          const SizedBox(height: 6),
                          Text(
                            tour.overviewDescription.isNotEmpty ? tour.overviewDescription : tour.shortIntro,
                            style: const TextStyle(color: AppColors.text, fontSize: 14, height: 1.55),
                          ),

                          // Departures (only upcoming dates)
                          const SizedBox(height: 20),
                          Text(tr('available_departures'), style: AppTheme.eyebrow()),
                          const SizedBox(height: 8),
                          if (upcomingDepartures.isNotEmpty)
                            ...upcomingDepartures.map((dep) {
                              final selected = activeDeparture?.departureId == dep.departureId;
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: Card(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                    side: BorderSide(
                                      color: selected ? AppColors.secondary : AppColors.border,
                                      width: selected ? 1.8 : 1,
                                    ),
                                  ),
                                  child: ListTile(
                                    onTap: () => setState(() => _selectedDeparture = dep),
                                    leading: Icon(
                                      selected ? Icons.radio_button_checked : Icons.radio_button_off,
                                      color: AppColors.secondary,
                                    ),
                                    title: Text(
                                      AppHelpers.formatDate(dep.departureDate),
                                      style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary),
                                    ),
                                    subtitle: Text('${dep.remainingSlots} ${tr('seats_left')} • ${dep.status}'),
                                    trailing: Text(
                                      AppHelpers.formatPrice(dep.priceOverride ?? tour.displayPrice),
                                      style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.secondaryDark),
                                    ),
                                  ),
                                ),
                              );
                            })
                          else
                            Card(
                              color: AppColors.softSection,
                              child: Padding(
                                padding: const EdgeInsets.all(14),
                                child: Row(
                                  children: [
                                    const Icon(Icons.event_busy_rounded, color: AppColors.textMuted),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        tr('no_upcoming_departures'),
                                        style: const TextStyle(color: AppColors.textMuted, fontSize: 13.5),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                          // Day-by-Day Itinerary
                          if (tour.itineraries.isNotEmpty) ...[
                            const SizedBox(height: 20),
                            Text(tr('day_itinerary'), style: AppTheme.eyebrow()),
                            const SizedBox(height: 8),
                            ...tour.itineraries.map((day) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: Card(
                                  child: ExpansionTile(
                                    tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
                                    title: Text(
                                      'Day ${day.dayNumber}: ${day.title}',
                                      style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary, fontSize: 14.5),
                                    ),
                                    subtitle: day.mealsIncluded.isNotEmpty
                                        ? Text('${tr('meals_label')}: ${day.mealsIncluded}', style: const TextStyle(fontSize: 12, color: AppColors.secondaryDark))
                                        : null,
                                    childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                                    children: [
                                      Text(day.description, style: const TextStyle(color: AppColors.text, fontSize: 13.5, height: 1.5)),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ],

                          // Included / Policies
                          if (tour.includedServices.isNotEmpty || tour.cancellationPolicy.isNotEmpty) ...[
                            const SizedBox(height: 16),
                            Card(
                              child: Padding(
                                padding: const EdgeInsets.all(14),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (tour.includedServices.isNotEmpty) ...[
                                      Text(tr('inclusions'), style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary)),
                                      const SizedBox(height: 4),
                                      Text(tour.includedServices, style: const TextStyle(fontSize: 13, height: 1.45)),
                                      const SizedBox(height: 12),
                                    ],
                                    if (tour.excludedServices.isNotEmpty) ...[
                                      Text(tr('exclusions'), style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary)),
                                      const SizedBox(height: 4),
                                      Text(tour.excludedServices, style: const TextStyle(fontSize: 13, height: 1.45)),
                                      const SizedBox(height: 12),
                                    ],
                                    if (tour.cancellationPolicy.isNotEmpty) ...[
                                      Text(tr('cancellation_policy'), style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary)),
                                      const SizedBox(height: 4),
                                      Text(tour.cancellationPolicy, style: const TextStyle(fontSize: 13, height: 1.45)),
                                    ],
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // Bottom Booking Bar
              Container(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                decoration: const BoxDecoration(
                  color: AppColors.surface,
                  border: Border(top: BorderSide(color: AppColors.border)),
                ),
                child: SafeArea(
                  top: false,
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(tr('starting_from'), style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
                          Text(
                            '${AppHelpers.formatPrice(unitPrice)} / ${tr('per_guest')}',
                            style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary, fontSize: 18),
                          ),
                        ],
                      ),
                      const Spacer(),
                      AppButton(
                        label: tr('proceed_to_booking'),
                        fullWidth: false,
                        variant: AppButtonVariant.secondary,
                        pill: true,
                        onPressed: activeDeparture != null
                            ? () {
                                Navigator.pushNamed(
                                  context,
                                  AppRoutes.booking,
                                  arguments: {
                                    'type': 'TOUR',
                                    'tour': tour,
                                    'departure': activeDeparture,
                                  },
                                );
                              }
                            : null,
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

  Widget _chip(String label, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(50)),
      child: Text(label, style: TextStyle(color: fg, fontSize: 11.5, fontWeight: FontWeight.w700)),
    );
  }
}
