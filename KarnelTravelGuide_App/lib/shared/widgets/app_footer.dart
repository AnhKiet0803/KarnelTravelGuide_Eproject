import 'package:flutter/material.dart';
import '../../app/route_names.dart';
import '../../app/theme.dart';
import '../../core/constants/app_constants.dart';
import '../../core/localization/app_localizations.dart';

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    final year = DateTime.now().year;

    return Container(
      margin: const EdgeInsets.only(top: 28),
      padding: const EdgeInsets.fromLTRB(20, 26, 20, 24),
      decoration: const BoxDecoration(
        color: AppColors.primaryDark,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: Colors.white12,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.flight_takeoff_rounded, color: Color(0xFFA6E9DF), size: 20),
              ),
              const SizedBox(width: 10),
              Text(
                AppConstants.brandName,
                style: AppTheme.editorialHeading(fontSize: 20, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            tr('footer_desc'),
            style: const TextStyle(color: Color(0xFFC9DCE7), fontSize: 13, height: 1.5),
          ),
          const SizedBox(height: 22),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr('footer_quick_links').toUpperCase(),
                      style: AppTheme.eyebrow(color: const Color(0xFFA6E9DF)),
                    ),
                    const SizedBox(height: 10),
                    _footerLink(context, tr('nav_explore'), () => Navigator.pushNamed(context, AppRoutes.destinations)),
                    _footerLink(context, tr('cat_tours'), () => Navigator.pushNamed(context, AppRoutes.tours)),
                    _footerLink(context, tr('cat_hotels'), () => Navigator.pushNamed(context, AppRoutes.services, arguments: 'Hotel')),
                    _footerLink(context, tr('cat_transport'), () => Navigator.pushNamed(context, AppRoutes.transport)),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr('footer_information').toUpperCase(),
                      style: AppTheme.eyebrow(color: const Color(0xFFA6E9DF)),
                    ),
                    const SizedBox(height: 10),
                    _footerLink(context, tr('about_menu'), () => Navigator.pushNamed(context, AppRoutes.about)),
                    _footerLink(context, tr('promotions_menu'), () => Navigator.pushNamed(context, AppRoutes.promotions)),
                    _footerLink(context, tr('feedback_menu'), () => Navigator.pushNamed(context, AppRoutes.feedback)),
                    _footerLink(context, tr('contact_menu'), () => Navigator.pushNamed(context, AppRoutes.contact)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Divider(color: Colors.white24),
          const SizedBox(height: 10),
          Center(
            child: Text(
              '© $year ${AppConstants.brandName}. ${tr('footer_rights')}',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Color(0xFF9FB4C7), fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _footerLink(BuildContext context, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Text(
          label,
          style: const TextStyle(color: Color(0xFFE2EEF5), fontSize: 13.5),
        ),
      ),
    );
  }
}
