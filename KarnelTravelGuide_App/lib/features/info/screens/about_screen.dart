import 'package:flutter/material.dart';
import '../../../app/route_names.dart';
import '../../../app/theme.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../shared/widgets/app_button.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    return Scaffold(
      appBar: AppBar(title: Text(tr('about_menu'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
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
                Text(tr('our_story_mission'), style: AppTheme.eyebrow(color: const Color(0xFFA6E9DF))),
                const SizedBox(height: 8),
                Text(
                  tr('about_hero_title'),
                  style: AppTheme.editorialHeading(fontSize: 24, color: Colors.white),
                ),
                const SizedBox(height: 10),
                Text(
                  tr('about_hero_desc'),
                  style: const TextStyle(color: Color(0xFFD7E7F2), fontSize: 14, height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.7,
            children: [
              _StatCard(value: '50+', label: tr('stat_destinations')),
              _StatCard(value: '15,000+', label: tr('stat_travelers')),
              _StatCard(value: '250+', label: tr('stat_tours_stays')),
              _StatCard(value: '99.2%', label: tr('stat_satisfaction')),
            ],
          ),
          const SizedBox(height: 20),
          Text(tr('our_ecosystem'), style: AppTheme.eyebrow()),
          const SizedBox(height: 6),
          Text(tr('comprehensive_services'), style: AppTheme.editorialHeading(fontSize: 20)),
          const SizedBox(height: 12),
          _serviceTile(
            context,
            Icons.map_outlined,
            tr('guided_tours_title'),
            tr('about_srv_tours'),
            () => Navigator.pushNamed(context, AppRoutes.tours),
          ),
          _serviceTile(
            context,
            Icons.hotel_outlined,
            tr('about_srv_hotels'),
            tr('about_srv_hotels_sub'),
            () => Navigator.pushNamed(context, AppRoutes.services, arguments: 'Hotel'),
          ),
          _serviceTile(
            context,
            Icons.restaurant_outlined,
            tr('about_srv_dining'),
            tr('about_srv_dining_sub'),
            () => Navigator.pushNamed(context, AppRoutes.services, arguments: 'Restaurant'),
          ),
          _serviceTile(
            context,
            Icons.directions_bus_outlined,
            tr('about_srv_transport'),
            tr('about_srv_transport_sub'),
            () => Navigator.pushNamed(context, AppRoutes.transport),
          ),
          const SizedBox(height: 20),
          Card(
            color: AppColors.secondaryLight,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(tr('sustainability_pledge'), style: AppTheme.eyebrow(color: AppColors.secondaryDark)),
                  const SizedBox(height: 6),
                  Text(tr('eco_travel_title'), style: AppTheme.editorialHeading(fontSize: 18)),
                  const SizedBox(height: 8),
                  Text(
                    tr('eco_travel_desc'),
                    style: const TextStyle(color: AppColors.text, fontSize: 13.5, height: 1.5),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          AppButton(
            label: tr('explore_destinations'),
            icon: Icons.explore_outlined,
            pill: true,
            onPressed: () => Navigator.pushNamed(context, AppRoutes.destinations),
          ),
        ],
      ),
    );
  }

  Widget _serviceTile(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Card(
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: AppColors.primaryLight,
            child: Icon(icon, color: AppColors.primary, size: 20),
          ),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14.5)),
          subtitle: Text(subtitle, style: const TextStyle(color: AppColors.textMuted, fontSize: 12.5)),
          trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.textMuted),
          onTap: onTap,
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(value, style: AppTheme.editorialHeading(fontSize: 22, color: AppColors.secondaryDark)),
            const SizedBox(height: 4),
            Text(label, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
