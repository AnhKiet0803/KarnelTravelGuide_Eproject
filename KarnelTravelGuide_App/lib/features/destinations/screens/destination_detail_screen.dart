import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/route_names.dart';
import '../../../app/theme.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../models/tourist_spot.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/error_state_widget.dart';
import '../../../shared/widgets/loading_widget.dart';
import '../../../shared/widgets/network_image_view.dart';
import '../../../shared/widgets/rating_stars.dart';
import '../providers/destinations_provider.dart';

class DestinationDetailScreen extends StatefulWidget {
  const DestinationDetailScreen({super.key, required this.spotId});

  final int spotId;

  @override
  State<DestinationDetailScreen> createState() => _DestinationDetailScreenState();
}

class _DestinationDetailScreenState extends State<DestinationDetailScreen> {
  late Future<TouristSpot> _future;
  int _selectedPhoto = 0;

  @override
  void initState() {
    super.initState();
    _future = context.read<DestinationsProvider>().loadSpotDetail(widget.spotId);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DestinationsProvider>();
    final saved = provider.isSaved(widget.spotId);
    final tr = context.tr;

    return Scaffold(
      appBar: AppBar(
        title: Text(tr('dest_guide_title')),
        actions: [
          IconButton(
            icon: Icon(
              saved ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              color: saved ? AppColors.error : AppColors.primary,
            ),
            onPressed: () => provider.toggleSaved(widget.spotId),
          ),
        ],
      ),
      body: FutureBuilder<TouristSpot>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return LoadingWidget(message: tr('loading_dest_guide'));
          }
          if (snapshot.hasError || !snapshot.hasData) {
            return ErrorStateWidget(
              message: snapshot.error?.toString() ?? 'Could not load destination.',
              onRetry: () => setState(() {
                _future = context.read<DestinationsProvider>().loadSpotDetail(widget.spotId);
              }),
            );
          }

          final spot = snapshot.data!;
          final gallery = spot.resolvedGallery;

          return ListView(
            padding: const EdgeInsets.only(bottom: 32),
            children: [
              NetworkImageView(
                url: gallery[_selectedPhoto.clamp(0, gallery.length - 1)],
                height: 250,
                width: double.infinity,
              ),
              if (gallery.length > 1)
                SizedBox(
                  height: 74,
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                    scrollDirection: Axis.horizontal,
                    itemCount: gallery.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (_, i) {
                      final active = i == _selectedPhoto;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedPhoto = i),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: active ? AppColors.secondary : Colors.transparent,
                              width: 2.2,
                            ),
                          ),
                          child: NetworkImageView(
                            url: gallery[i],
                            width: 86,
                            height: 62,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        if (spot.categoryName.isNotEmpty)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.secondaryLight,
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Text(
                              spot.categoryName,
                              style: const TextStyle(color: AppColors.secondaryDark, fontSize: 12, fontWeight: FontWeight.w700),
                            ),
                          ),
                        const Spacer(),
                        RatingStars(rating: spot.rating, showLabel: true),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(spot.spotName, style: AppTheme.editorialHeading(fontSize: 26)),
                    if (spot.address.isNotEmpty || spot.locationName.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined, size: 16, color: AppColors.textMuted),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              spot.address.isNotEmpty ? spot.address : spot.locationName,
                              style: const TextStyle(color: AppColors.textMuted, fontSize: 13.5),
                            ),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 16),
                    // Key Facts Strip
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          children: [
                            _factRow(Icons.location_city_outlined, tr('region_label'), spot.locationName.isNotEmpty ? spot.locationName : tr('vietnam')),
                            if (spot.openingHours.isNotEmpty) ...[
                              const Divider(height: 18),
                              _factRow(Icons.schedule_rounded, tr('opening_hours'), spot.openingHours),
                            ],
                            if (spot.ticketPriceInfo.isNotEmpty) ...[
                              const Divider(height: 18),
                              _factRow(Icons.confirmation_number_outlined, tr('admission'), spot.ticketPriceInfo),
                            ],
                            if (spot.bestTimeToVisit.isNotEmpty) ...[
                              const Divider(height: 18),
                              _factRow(Icons.wb_sunny_outlined, tr('best_time'), spot.bestTimeToVisit),
                            ],
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(tr('overview_travel_guide'), style: AppTheme.eyebrow()),
                    const SizedBox(height: 8),
                    Text(
                      spot.detailedDescription.isNotEmpty
                          ? spot.detailedDescription
                          : (spot.shortSummary.isNotEmpty
                              ? spot.shortSummary
                              : 'Discover the timeless beauty, local culture, and scenic views of ${spot.spotName}.'),
                      style: const TextStyle(color: AppColors.text, fontSize: 14.5, height: 1.6),
                    ),
                    if (spot.highlights.isNotEmpty) ...[
                      const SizedBox(height: 18),
                      Text(tr('highlights'), style: AppTheme.eyebrow()),
                      const SizedBox(height: 8),
                      ...spot.highlights.map(
                        (h) => Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.check_circle_rounded, color: AppColors.secondary, size: 18),
                              const SizedBox(width: 8),
                              Expanded(child: Text(h, style: const TextStyle(fontSize: 14))),
                            ],
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        Expanded(
                          child: AppButton(
                            label: tr('browse_tours'),
                            icon: Icons.map_outlined,
                            onPressed: () => Navigator.pushNamed(
                              context,
                              AppRoutes.tours,
                              arguments: spot.locationName,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: AppButton(
                            label: tr('write_review'),
                            variant: AppButtonVariant.outline,
                            icon: Icons.rate_review_outlined,
                            onPressed: () => Navigator.pushNamed(
                              context,
                              AppRoutes.feedback,
                              arguments: {'targetType': 'SPOT', 'targetId': spot.spotId},
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _factRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.secondaryDark),
        const SizedBox(width: 10),
        Text(label, style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
        const Spacer(),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.primary, fontSize: 13.5),
          ),
        ),
      ],
    );
  }
}
