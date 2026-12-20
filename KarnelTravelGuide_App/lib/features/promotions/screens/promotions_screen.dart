import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../../app/route_names.dart';
import '../../../app/theme.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/utils/helpers.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/empty_state_widget.dart';
import '../../../shared/widgets/error_state_widget.dart';
import '../../../shared/widgets/loading_widget.dart';
import '../../../shared/widgets/network_image_view.dart';
import '../../../shared/widgets/pagination_bar.dart';
import '../providers/promotions_provider.dart';

class PromotionsScreen extends StatefulWidget {
  const PromotionsScreen({super.key});

  @override
  State<PromotionsScreen> createState() => _PromotionsScreenState();
}

class _PromotionsScreenState extends State<PromotionsScreen> {
  static const int _pageSize = 10;
  static const _categories = ['ALL', 'TOUR', 'HOTEL', 'TRANSPORT'];
  final _scrollCtrl = ScrollController();
  int _currentPage = 1;

  @override
  void dispose() {
    _scrollCtrl.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PromotionsProvider>().loadPromotions();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PromotionsProvider>();
    final promos = provider.filteredPromotions;
    final tr = context.tr;

    return Scaffold(
      appBar: AppBar(title: Text(tr('special_promotions_title'))),
      body: Column(
        children: [
          SizedBox(
            height: 46,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, index) {
                final cat = _categories[index];
                final active = provider.category == cat;
                return ChoiceChip(
                  label: Text(cat == 'ALL' ? tr('all_offers') : cat[0] + cat.substring(1).toLowerCase()),
                  selected: active,
                  labelStyle: TextStyle(
                    color: active ? Colors.white : AppColors.text,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) => provider.setCategory(cat),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    onChanged: provider.setKeyword,
                    decoration: InputDecoration(
                      hintText: tr('search_promos_hint'),
                      prefixIcon: const Icon(Icons.search_rounded),
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: Text(tr('all_dates'), style: const TextStyle(fontSize: 12)),
                  selected: provider.showInactive,
                  onSelected: provider.setShowInactive,
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: provider.isLoading
                ? LoadingWidget(message: tr('loading_promos'))
                : provider.error != null
                    ? ErrorStateWidget(message: provider.error!, onRetry: provider.loadPromotions)
                    : promos.isEmpty
                        ? EmptyStateWidget(
                            icon: Icons.local_offer_outlined,
                            title: tr('no_promos_available'),
                            subtitle: tr('no_promos_subtitle'),
                          )
                        : RefreshIndicator(
                            onRefresh: provider.loadPromotions,
                            child: Builder(
                              builder: (context) {
                                final totalPages = (promos.length / _pageSize).ceil().clamp(1, 9999);
                                final safePage = _currentPage.clamp(1, totalPages);
                                final start = (safePage - 1) * _pageSize;
                                final pageItems = promos.skip(start).take(_pageSize).toList();
                                final hasPagination = promos.length > _pageSize;

                                return ListView.separated(
                                  controller: _scrollCtrl,
                                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
                                  itemCount: pageItems.length + (hasPagination ? 1 : 0),
                                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                                  itemBuilder: (context, index) {
                                    if (hasPagination && index == pageItems.length) {
                                      return PaginationBar(
                                        currentPage: safePage,
                                        totalItems: promos.length,
                                        pageSize: _pageSize,
                                        onPageChanged: (page) {
                                          setState(() => _currentPage = page);
                                          if (_scrollCtrl.hasClients) {
                                            _scrollCtrl.animateTo(0, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
                                          }
                                        },
                                      );
                                    }
                                    final promo = pageItems[index];
                                    final countdown = AppHelpers.formatCountdown(promo.endDate);
                                    return Card(
                                  clipBehavior: Clip.antiAlias,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Stack(
                                        children: [
                                          NetworkImageView(url: promo.resolvedThumbnail, height: 150, width: double.infinity),
                                          Positioned(
                                            top: 10,
                                            left: 10,
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                              decoration: BoxDecoration(
                                                color: AppColors.accent,
                                                borderRadius: BorderRadius.circular(50),
                                              ),
                                              child: Text(
                                                promo.discountBadge,
                                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12),
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            top: 10,
                                            right: 10,
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                              decoration: BoxDecoration(
                                                color: promo.liveStatus == 'Active'
                                                    ? AppColors.success
                                                    : AppColors.primary,
                                                borderRadius: BorderRadius.circular(50),
                                              ),
                                              child: Text(
                                                promo.liveStatus,
                                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 11),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(14),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            if (promo.locationName.isNotEmpty || promo.remainingSlots != null) ...[
                                              Row(
                                                children: [
                                                  if (promo.locationName.isNotEmpty) ...[
                                                    const Icon(Icons.location_on_outlined, size: 14, color: AppColors.secondaryDark),
                                                    const SizedBox(width: 4),
                                                    Text(
                                                      promo.locationName,
                                                      style: const TextStyle(color: AppColors.secondaryDark, fontSize: 12, fontWeight: FontWeight.w600),
                                                    ),
                                                  ],
                                                  const Spacer(),
                                                  if (promo.remainingSlots != null)
                                                    Text(
                                                      '${promo.remainingSlots} ${tr('left_suffix')}',
                                                      style: const TextStyle(color: AppColors.accentDark, fontSize: 12, fontWeight: FontWeight.w700),
                                                    ),
                                                ],
                                              ),
                                              const SizedBox(height: 6),
                                            ],
                                            Text(promo.title, style: AppTheme.editorialHeading(fontSize: 18)),
                                            if (promo.description.isNotEmpty) ...[
                                              const SizedBox(height: 4),
                                              Text(
                                                promo.description,
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(color: AppColors.textMuted, fontSize: 13),
                                              ),
                                            ],
                                            if (promo.discountedPrice != null && promo.originalPrice != null) ...[
                                              const SizedBox(height: 8),
                                              Row(
                                                children: [
                                                  Text(
                                                    AppHelpers.formatPrice(promo.discountedPrice),
                                                    style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.primary, fontSize: 17),
                                                  ),
                                                  const SizedBox(width: 8),
                                                  Text(
                                                    AppHelpers.formatPrice(promo.originalPrice),
                                                    style: const TextStyle(
                                                      decoration: TextDecoration.lineThrough,
                                                      color: AppColors.textMuted,
                                                      fontSize: 13,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                            const SizedBox(height: 10),
                                            if (promo.promoCode.isNotEmpty)
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                                decoration: BoxDecoration(
                                                  color: AppColors.softSection,
                                                  borderRadius: BorderRadius.circular(10),
                                                  border: Border.all(color: AppColors.border),
                                                ),
                                                child: Row(
                                                  children: [
                                                    const Icon(Icons.confirmation_number_outlined, size: 16, color: AppColors.secondaryDark),
                                                    const SizedBox(width: 8),
                                                    Expanded(
                                                      child: Text(
                                                        promo.promoCode,
                                                        style: const TextStyle(
                                                          fontFamily: 'monospace',
                                                          fontWeight: FontWeight.w700,
                                                          color: AppColors.primary,
                                                          letterSpacing: 1,
                                                        ),
                                                      ),
                                                    ),
                                                    TextButton(
                                                      onPressed: () {
                                                        Clipboard.setData(ClipboardData(text: promo.promoCode));
                                                        ScaffoldMessenger.of(context).showSnackBar(
                                                          SnackBar(content: Text('${tr('copied')} "${promo.promoCode}"!')),
                                                        );
                                                      },
                                                      child: Text(tr('copy')),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            const SizedBox(height: 10),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(
                                                  countdown.isNotEmpty ? countdown : tr('limited_time_offer'),
                                                  style: const TextStyle(color: AppColors.accentDark, fontWeight: FontWeight.w600, fontSize: 12),
                                                ),
                                                AppButton(
                                                  label: tr('book_now'),
                                                  fullWidth: false,
                                                  height: 38,
                                                  pill: true,
                                                  onPressed: promo.liveStatus == 'Active'
                                                      ? () {
                                                          final matchedTour = provider.tourForPromo(promo);
                                                          final bookingType = (promo.targetType.contains('PROVIDER') || promo.targetType.contains('HOTEL'))
                                                              ? 'HOTEL'
                                                              : (promo.targetType.contains('SCHEDULE') || promo.targetType.contains('TRANSPORT'))
                                                                  ? 'TRANSPORT'
                                                                  : 'TOUR';
                                                          if (bookingType == 'TOUR' && matchedTour != null && !matchedTour.hasUpcomingDepartures) {
                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                              SnackBar(content: Text(tr('no_upcoming_departures'))),
                                                            );
                                                            return;
                                                          }
                                                          final upcomingDep = matchedTour?.upcomingDepartures.firstOrNull;
                                                          Navigator.pushNamed(
                                                            context,
                                                            AppRoutes.booking,
                                                            arguments: {
                                                              'type': bookingType,
                                                              'tour': ?matchedTour,
                                                              'departure': ?upcomingDep,
                                                              'promoCode': promo.promoCode,
                                                            },
                                                          );
                                                        }
                                                      : null,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  );
                                },
                              );
                            },
                          ),
                        ),
          ),
        ],
      ),
    );
  }
}
