import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/route_names.dart';
import '../../../app/theme.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/utils/helpers.dart';
import '../../../shared/widgets/empty_state_widget.dart';
import '../../../shared/widgets/error_state_widget.dart';
import '../../../shared/widgets/loading_widget.dart';
import '../../../shared/widgets/network_image_view.dart';
import '../../../shared/widgets/pagination_bar.dart';
import '../../../shared/widgets/rating_stars.dart';
import '../providers/services_provider.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key, this.initialType, this.initialKeyword});

  final String? initialType;
  final String? initialKeyword;

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  static const int _pageSize = 10;
  static const _types = ['All', 'Hotel', 'Restaurant', 'Resort'];
  final _searchCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  int _currentPage = 1;

  @override
  void initState() {
    super.initState();
    if (widget.initialKeyword != null) _searchCtrl.text = widget.initialKeyword!;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ServicesProvider>().loadProviders(
            initialType: widget.initialType ?? 'All',
            initialKeyword: widget.initialKeyword,
          );
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  String _titleFor(BuildContext context, String type) {
    final tr = context.tr;
    switch (type) {
      case 'Hotel':
        return tr('hotels');
      case 'Restaurant':
        return tr('restaurants');
      case 'Resort':
        return tr('luxury_resorts_title');
      default:
        return tr('stays_dining_title');
    }
  }

  String _chipLabel(BuildContext context, String type) {
    final tr = context.tr;
    switch (type) {
      case 'Hotel':
        return tr('hotels');
      case 'Restaurant':
        return tr('restaurants');
      case 'Resort':
        return tr('resorts');
      default:
        return tr('all_stays_dining');
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ServicesProvider>();
    final items = provider.filteredProviders;
    final tr = context.tr;

    return Scaffold(
      appBar: AppBar(title: Text(_titleFor(context, provider.serviceType))),
      body: Column(
        children: [
          SizedBox(
            height: 48,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              scrollDirection: Axis.horizontal,
              itemCount: _types.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, index) {
                final type = _types[index];
                final active = provider.serviceType.toLowerCase() == type.toLowerCase();
                return ChoiceChip(
                  label: Text(_chipLabel(context, type)),
                  selected: active,
                  labelStyle: TextStyle(
                    color: active ? Colors.white : AppColors.text,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) => provider.setServiceType(type),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Column(
              children: [
                TextField(
                  controller: _searchCtrl,
                  onChanged: provider.setKeyword,
                  decoration: InputDecoration(
                    hintText: tr('services_search_hint'),
                    prefixIcon: const Icon(Icons.search_rounded),
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<int?>(
                        initialValue: provider.locationId,
                        isExpanded: true,
                        isDense: true,
                        decoration: InputDecoration(
                          labelText: tr('destination_region'),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        ),
                        items: [
                          DropdownMenuItem<int?>(
                            value: null,
                            child: Text(tr('all_cities'), overflow: TextOverflow.ellipsis, maxLines: 1),
                          ),
                          ...provider.locations.map(
                            (l) => DropdownMenuItem<int?>(
                              value: l.locationId,
                              child: Text(l.locationName, overflow: TextOverflow.ellipsis, maxLines: 1),
                            ),
                          ),
                        ],
                        onChanged: provider.setLocation,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: DropdownButtonFormField<int?>(
                        initialValue: provider.minStars,
                        isExpanded: true,
                        isDense: true,
                        decoration: InputDecoration(
                          labelText: tr('star_rating'),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        ),
                        items: [
                          DropdownMenuItem<int?>(
                            value: null,
                            child: Text(tr('any_rating'), overflow: TextOverflow.ellipsis, maxLines: 1),
                          ),
                          DropdownMenuItem<int?>(
                            value: 5,
                            child: Text(tr('stars_5'), overflow: TextOverflow.ellipsis, maxLines: 1),
                          ),
                          DropdownMenuItem<int?>(
                            value: 4,
                            child: Text(tr('stars_4_plus'), overflow: TextOverflow.ellipsis, maxLines: 1),
                          ),
                          DropdownMenuItem<int?>(
                            value: 3,
                            child: Text(tr('stars_3_plus'), overflow: TextOverflow.ellipsis, maxLines: 1),
                          ),
                        ],
                        onChanged: provider.setMinStars,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        '${items.length} ${tr('properties_found')}',
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: AppColors.textMuted, fontSize: 12.5, fontWeight: FontWeight.w600),
                      ),
                    ),
                    DropdownButton<String>(
                      value: provider.sortBy,
                      underline: const SizedBox(),
                      style: const TextStyle(color: AppColors.primary, fontSize: 12.5, fontWeight: FontWeight.w600),
                      items: [
                        DropdownMenuItem(value: 'recommended', child: Text(tr('recommended'))),
                        DropdownMenuItem(value: 'price_asc', child: Text(tr('sort_price_low'))),
                        DropdownMenuItem(value: 'price_desc', child: Text(tr('sort_price_high'))),
                        DropdownMenuItem(value: 'rating', child: Text(tr('guest_rating'))),
                      ],
                      onChanged: (v) {
                        if (v != null) provider.setSortBy(v);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: provider.isLoading
                ? LoadingWidget(message: tr('loading_services'))
                : provider.error != null
                    ? ErrorStateWidget(message: provider.error!, onRetry: provider.loadProviders)
                    : items.isEmpty
                        ? EmptyStateWidget(
                            title: tr('no_properties_match'),
                            actionLabel: tr('reset_filters'),
                            onAction: () {
                              _searchCtrl.clear();
                              provider.resetFilters();
                            },
                          )
                        : RefreshIndicator(
                            onRefresh: provider.loadProviders,
                            child: Builder(
                              builder: (context) {
                                final totalPages = (items.length / _pageSize).ceil().clamp(1, 9999);
                                final safePage = _currentPage.clamp(1, totalPages);
                                final start = (safePage - 1) * _pageSize;
                                final pageItems = items.skip(start).take(_pageSize).toList();
                                final hasPagination = items.length > _pageSize;

                                return ListView.separated(
                                  controller: _scrollCtrl,
                                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
                                  itemCount: pageItems.length + (hasPagination ? 1 : 0),
                                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                                  itemBuilder: (context, index) {
                                    if (hasPagination && index == pageItems.length) {
                                      return PaginationBar(
                                        currentPage: safePage,
                                        totalItems: items.length,
                                        pageSize: _pageSize,
                                        onPageChanged: (page) {
                                          setState(() => _currentPage = page);
                                          if (_scrollCtrl.hasClients) {
                                            _scrollCtrl.animateTo(0, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
                                          }
                                        },
                                      );
                                    }
                                    final item = pageItems[index];
                                    return Card(
                                      clipBehavior: Clip.antiAlias,
                                      child: InkWell(
                                        onTap: () => Navigator.pushNamed(
                                          context,
                                          AppRoutes.serviceDetail,
                                          arguments: item.providerId,
                                        ),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Stack(
                                              children: [
                                                NetworkImageView(url: item.resolvedThumbnail, height: 170, width: double.infinity),
                                                Positioned(
                                                  top: 10,
                                                  left: 10,
                                                  child: Container(
                                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                    decoration: BoxDecoration(
                                                      color: AppColors.primary.withValues(alpha: 0.88),
                                                      borderRadius: BorderRadius.circular(50),
                                                    ),
                                                    child: Text(
                                                      item.serviceType,
                                                      style: const TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w700),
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
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          item.locationName.isNotEmpty ? item.locationName : 'Vietnam',
                                                          overflow: TextOverflow.ellipsis,
                                                          style: const TextStyle(color: AppColors.secondaryDark, fontSize: 12.5, fontWeight: FontWeight.w600),
                                                        ),
                                                      ),
                                                      const SizedBox(width: 8),
                                                      RatingStars(rating: item.starRating.toDouble(), size: 14),
                                                    ],
                                                  ),
                                                  const SizedBox(height: 4),
                                                  Text(item.providerName, style: AppTheme.editorialHeading(fontSize: 18)),
                                                  if (item.address.isNotEmpty) ...[
                                                    const SizedBox(height: 4),
                                                    Text(
                                                      item.address,
                                                      maxLines: 1,
                                                      overflow: TextOverflow.ellipsis,
                                                      style: const TextStyle(color: AppColors.textMuted, fontSize: 12.5),
                                                    ),
                                                  ],
                                                  if (item.amenities.isNotEmpty) ...[
                                                    const SizedBox(height: 8),
                                                    Wrap(
                                                      spacing: 6,
                                                      runSpacing: 4,
                                                      children: item.amenities.take(3).map((a) {
                                                        return Container(
                                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                                          decoration: BoxDecoration(
                                                            color: AppColors.softSection,
                                                            borderRadius: BorderRadius.circular(6),
                                                          ),
                                                          child: Text(a, style: const TextStyle(fontSize: 11, color: AppColors.text)),
                                                        );
                                                      }).toList(),
                                                    ),
                                                  ],
                                                  const SizedBox(height: 10),
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Text(
                                                        '${tr('from')} ${AppHelpers.formatPrice(item.minPrice)}',
                                                        style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary, fontSize: 16),
                                                      ),
                                                      Text(
                                                        tr('explore_arrow'),
                                                        style: const TextStyle(color: AppColors.secondaryDark, fontWeight: FontWeight.w700),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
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