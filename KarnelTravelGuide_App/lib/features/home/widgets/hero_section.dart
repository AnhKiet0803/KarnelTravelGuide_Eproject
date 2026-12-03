import 'package:flutter/material.dart';
import '../../../app/route_names.dart';
import '../../../app/theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../shared/widgets/network_image_view.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      height: 330,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.16),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const NetworkImageView(url: AppConstants.fallbackHeroImage),
          Container(decoration: const BoxDecoration(gradient: AppColors.heroOverlay)),
          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  tr('hero_eyebrow'),
                  style: AppTheme.eyebrow(color: const Color(0xFFA6E9DF)),
                ),
                const SizedBox(height: 8),
                Text(
                  tr('hero_title'),
                  style: AppTheme.editorialHeading(fontSize: 30, color: Colors.white, height: 1.15),
                ),
                const SizedBox(height: 8),
                Text(
                  tr('hero_subtitle'),
                  style: const TextStyle(color: Color(0xFFE9F3F6), fontSize: 13.5, height: 1.4),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    ElevatedButton(
                      onPressed: () => Navigator.pushNamed(context, AppRoutes.destinations),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.secondary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
                      ),
                      child: Text(tr('explore_destinations')),
                    ),
                    OutlinedButton(
                      onPressed: () => Navigator.pushNamed(context, AppRoutes.tours),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white70),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
                      ),
                      child: Text(tr('browse_tours')),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}