import 'package:flutter/material.dart';
import '../../../app/route_names.dart';
import '../../../app/theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../shared/widgets/network_image_view.dart';
import '../../../shared/widgets/section_header.dart';

class ServicesGridSection extends StatelessWidget {
  const ServicesGridSection({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    final items = [
      (tr('cat_destinations'), AppConstants.fallbackDestinationImage, AppRoutes.destinations, null),
      (tr('cat_tours'), AppConstants.fallbackTourImage, AppRoutes.tours, null),
      (tr('cat_hotels'), AppConstants.fallbackHotelImage, AppRoutes.services, 'Hotel'),
      (tr('cat_restaurants'), AppConstants.fallbackRestaurantImage, AppRoutes.services, 'Restaurant'),
      (tr('cat_resorts'), AppConstants.fallbackResortImage, AppRoutes.services, 'Resort'),
      (tr('cat_transport'), AppConstants.fallbackTransportImage, AppRoutes.transport, null),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            eyebrow: tr('home_ecosystem_eyebrow'),
            title: tr('home_ecosystem_title'),
          ),
          const SizedBox(height: 14),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.55,
            ),
            itemBuilder: (context, index) {
              final (title, image, route, arg) = items[index];
              return GestureDetector(
                onTap: () => Navigator.pushNamed(context, route, arguments: arg),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      NetworkImageView(url: image),
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0x10051E30), Color(0xD9051E30)],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 10,
                        right: 10,
                        child: Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.22),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.arrow_outward_rounded, color: Colors.white, size: 16),
                        ),
                      ),
                      Positioned(
                        left: 12,
                        right: 12,
                        bottom: 10,
                        child: Text(
                          title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
