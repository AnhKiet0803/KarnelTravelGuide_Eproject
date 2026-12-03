import 'package:flutter/material.dart';
import '../../../app/theme.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../shared/widgets/section_header.dart';

class WhyChooseUsSection extends StatelessWidget {
  const WhyChooseUsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    final items = [
      (
        Icons.verified_user_outlined,
        tr('why_1_title'),
        tr('why_1_desc'),
      ),
      (
        Icons.auto_awesome_outlined,
        tr('why_2_title'),
        tr('why_2_desc'),
      ),
      (
        Icons.luggage_outlined,
        tr('why_3_title'),
        tr('why_3_desc'),
      ),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 26, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            eyebrow: tr('why_eyebrow'),
            title: tr('why_title'),
          ),
          const SizedBox(height: 12),
          ...items.map((item) {
            final (icon, title, desc) = item;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(11),
                        decoration: const BoxDecoration(
                          color: AppColors.secondaryLight,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(icon, color: AppColors.secondaryDark, size: 22),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(title, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary, fontSize: 15)),
                            const SizedBox(height: 3),
                            Text(desc, style: const TextStyle(color: AppColors.textMuted, fontSize: 13, height: 1.4)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
