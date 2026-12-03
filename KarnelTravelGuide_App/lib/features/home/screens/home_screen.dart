import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/route_names.dart';
import '../../../app/theme.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/utils/helpers.dart';
import '../../../shared/widgets/app_footer.dart';
import '../../../shared/widgets/loading_widget.dart';
import '../../../shared/widgets/network_image_view.dart';
import '../../../shared/widgets/section_header.dart';
import '../providers/home_provider.dart';
import '../widgets/hero_section.dart';
import '../widgets/home_search_bar.dart';
import '../widgets/services_grid_section.dart';
import '../widgets/why_choose_us_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeProvider>().loadHomeData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HomeProvider>();
    final tr = context.tr;

    return RefreshIndicator(
      onRefresh: () => provider.loadHomeData(force: true),
      child: ListView(
        padding: const EdgeInsets.only(bottom: 96),
        children: [
          const HeroSection(),
          const HomeSearchBar(),
          const ServicesGridSection(),

          // Top Destinations
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 26, 16, 12),
            child: SectionHeader(
              eyebrow: tr('top_destinations'),
              title: tr('iconic_places'),
              actionLabel: tr('see_all'),
              onAction: () => Navigator.pushNamed(context, AppRoutes.destinations),
            ),
          ),
          if (provider.isLoading && provider.featuredSpots.isEmpty)
            LoadingWidget(message: tr('loading_featured_spots'))
          else if (provider.featuredSpots.isNotEmpty)
            SizedBox(
              height: 230,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: provider.featuredSpots.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final spot = provider.featuredSpots[index];
                  return GestureDetector(
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.destinationDetail,
                      arguments: spot.spotId,
                    ),
                    child: Container(
                      width: 185,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.12),
                            blurRadius: 14,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          NetworkImageView(url: spot.resolvedThumbnail),
                          Container(
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Colors.transparent, Color(0xD9051A2A)],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                stops: [0.35, 1.0],
                              ),
                            ),
                          ),
                          Positioned(
                            left: 12,
                            right: 12,
                            bottom: 12,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (spot.locationName.isNotEmpty)
                                  Row(
                                    children: [
                                      const Icon(Icons.location_on_outlined, color: Color(0xFFA6E9DF), size: 13),
                                      const SizedBox(width: 3),
                                      Expanded(
                                        child: Text(
                                          spot.locationName,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(color: Color(0xFFA6E9DF), fontSize: 11.5, fontWeight: FontWeight.w600),
                                        ),
                                      ),
                                    ],
                                  ),
                                const SizedBox(height: 3),
                                Text(
                                  spot.spotName,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTheme.editorialHeading(fontSize: 16, color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

          // AI Personalized Recommendations
          if (provider.recommendations.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 26, 16, 12),
              child: SectionHeader(
                eyebrow: tr('ai_curated'),
                title: tr('recommended_for_you'),
                actionLabel: tr('smart_search'),
                onAction: () => Navigator.pushNamed(context, AppRoutes.search),
              ),
            ),
            SizedBox(
              height: 225,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: provider.recommendations.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final rec = provider.recommendations[index];
                  return GestureDetector(
                    onTap: () {
                      final type = rec.itemType.toUpperCase();
                      if (type == 'TOUR') {
                        Navigator.pushNamed(context, AppRoutes.tourDetail, arguments: rec.itemId);
                      } else if (type == 'SERVICE' || type == 'PROVIDER') {
                        Navigator.pushNamed(context, AppRoutes.serviceDetail, arguments: rec.itemId);
                      } else {
                        Navigator.pushNamed(context, AppRoutes.destinationDetail, arguments: rec.itemId);
                      }
                    },
                    child: Container(
                      width: 230,
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: AppColors.border),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            children: [
                              NetworkImageView(url: rec.resolvedImage, height: 115, width: 230),
                              Positioned(
                                top: 8,
                                left: 8,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withValues(alpha: 0.85),
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                  child: Text(
                                    rec.locationName.isNotEmpty
                                        ? rec.locationName
                                        : (rec.categoryLabel.isNotEmpty ? rec.categoryLabel : tr('ai_match')),
                                    style: const TextStyle(color: Colors.white, fontSize: 10.5, fontWeight: FontWeight.w700),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  rec.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary, fontSize: 14),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  rec.reason.isNotEmpty ? rec.reason : rec.locationName,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(color: AppColors.textMuted, fontSize: 12, height: 1.3),
                                ),
                                if (rec.price != null && rec.price! > 0) ...[
                                  const SizedBox(height: 6),
                                  Text(
                                    AppHelpers.formatPrice(rec.price),
                                    style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.secondaryDark, fontSize: 13.5),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],

          // Featured Tours
          if (provider.featuredTours.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 26, 16, 12),
              child: SectionHeader(
                eyebrow: tr('guided_journeys'),
                title: tr('featured_tours'),
                actionLabel: tr('all_tours'),
                onAction: () => Navigator.pushNamed(context, AppRoutes.tours),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: provider.featuredTours.map((tour) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => Navigator.pushNamed(context, AppRoutes.tourDetail, arguments: tour.tourId),
                        child: Row(
                          children: [
                            NetworkImageView(url: tour.resolvedThumbnail, width: 112, height: 112),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: AppColors.secondaryLight,
                                            borderRadius: BorderRadius.circular(50),
                                          ),
                                          child: Text(
                                            tour.displayDuration,
                                            style: const TextStyle(color: AppColors.secondaryDark, fontSize: 11, fontWeight: FontWeight.w700),
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        Expanded(
                                          child: Text(
                                            tour.destinationLocationName,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      tour.tourName,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary, fontSize: 14.5),
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          '${tr('from')} ${AppHelpers.formatPrice(tour.displayPrice)}',
                                          style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.secondaryDark, fontSize: 14),
                                        ),
                                        Text(
                                          '${tr('details')} →',
                                          style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 12.5),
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
                }).toList(),
              ),
            ),
          ],

          // Promotions Banner
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, Color(0xFF0E6478)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(tr('exclusive_deals'), style: AppTheme.eyebrow(color: const Color(0xFFA6E9DF))),
                        const SizedBox(height: 4),
                        Text(
                          tr('deals_title'),
                          style: AppTheme.editorialHeading(fontSize: 20, color: Colors.white),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          tr('deals_subtitle'),
                          style: const TextStyle(color: Color(0xFFD7E7F2), fontSize: 12.5),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, AppRoutes.promotions),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accent,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                    ),
                    child: Text(tr('offers')),
                  ),
                ],
              ),
            ),
          ),

          const WhyChooseUsSection(),
          const AppFooter(),
        ],
      ),
    );
  }
}
