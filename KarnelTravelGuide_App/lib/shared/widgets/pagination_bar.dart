import 'dart:math';
import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../core/localization/app_localizations.dart';

class PaginationBar extends StatelessWidget {
  const PaginationBar({
    super.key,
    required this.currentPage,
    required this.totalItems,
    required this.pageSize,
    required this.onPageChanged,
  });

  final int currentPage;
  final int totalItems;
  final int pageSize;
  final ValueChanged<int> onPageChanged;

  int get totalPages => max(1, (totalItems / pageSize).ceil());

  @override
  Widget build(BuildContext context) {
    if (totalItems <= pageSize) return const SizedBox.shrink();

    final pages = totalPages;
    final safePage = currentPage.clamp(1, pages);
    final isVi = context.l10n.isVi;
    final startIdx = (safePage - 1) * pageSize + 1;
    final endIdx = min(safePage * pageSize, totalItems);

    return Container(
      margin: const EdgeInsets.only(top: 12, bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            isVi
                ? 'Hiển thị $startIdx–$endIdx trong $totalItems mục • Trang $safePage/$pages'
                : 'Showing $startIdx–$endIdx of $totalItems • Page $safePage/$pages',
            style: const TextStyle(
              color: AppColors.textMuted,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _navBtn(
                  icon: Icons.chevron_left_rounded,
                  enabled: safePage > 1,
                  onTap: () => onPageChanged(safePage - 1),
                ),
                const SizedBox(width: 6),
                ..._visiblePages(safePage, pages).map((item) {
                  if (item == -1) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 5),
                      child: Text(
                        '...',
                        style: TextStyle(
                          color: AppColors.textMuted,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    );
                  }
                  final active = item == safePage;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: active ? null : () => onPageChanged(item),
                      child: Container(
                        height: 34,
                        constraints: const BoxConstraints(minWidth: 34),
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          color: active ? AppColors.primary : AppColors.softSection,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: active ? AppColors.primary : AppColors.border,
                          ),
                        ),
                        child: Center(
                          widthFactor: 1,
                          child: Text(
                            '$item',
                            style: TextStyle(
                              color: active ? Colors.white : AppColors.primary,
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(width: 6),
                _navBtn(
                  icon: Icons.chevron_right_rounded,
                  enabled: safePage < pages,
                  onTap: () => onPageChanged(safePage + 1),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _navBtn({
    required IconData icon,
    required bool enabled,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: enabled ? onTap : null,
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: enabled ? AppColors.surface : AppColors.softSection,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.border),
        ),
        child: Center(
          child: Icon(
            icon,
            size: 20,
            color: enabled ? AppColors.primary : AppColors.textMuted.withValues(alpha: 0.45),
          ),
        ),
      ),
    );
  }

  List<int> _visiblePages(int current, int total) {
    if (total <= 5) {
      return List.generate(total, (i) => i + 1);
    }
    final result = <int>[1];
    if (current > 3) result.add(-1);
    final start = max(2, current - 1);
    final end = min(total - 1, current + 1);
    for (int i = start; i <= end; i++) {
      result.add(i);
    }
    if (current < total - 2) result.add(-1);
    result.add(total);
    return result;
  }
}
