import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/route_names.dart';
import '../../../app/theme.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/utils/helpers.dart';
import '../../../models/service_provider.dart';
import '../../../models/tour.dart';
import '../../../models/tourist_spot.dart';
import '../../../shared/widgets/empty_state_widget.dart';
import '../../../shared/widgets/error_state_widget.dart';
import '../../../shared/widgets/loading_widget.dart';
import '../../../shared/widgets/network_image_view.dart';
import '../../../shared/widgets/rating_stars.dart';
import '../providers/search_provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, this.initialQuery, this.embedded = false});

  final String? initialQuery;
  final bool embedded;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> with SingleTickerProviderStateMixin {
  final _keywordCtrl = TextEditingController();
  final _budgetCtrl = TextEditingController();
  late final TabController _tabCtrl;
  bool _showFilters = false;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 4, vsync: this);
    if (widget.initialQuery != null && widget.initialQuery!.isNotEmpty) {
      _keywordCtrl.text = widget.initialQuery!;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SearchProvider>().runClassicSearch(_keywordCtrl.text);
    });
  }

  @override
  void dispose() {
    _keywordCtrl.dispose();
    _budgetCtrl.dispose();
    _tabCtrl.dispose();
    super.dispose();
  }

  void _applyQuickChip(String term, {String type = ''}) {
    _keywordCtrl.text = term;
    final provider = context.read<SearchProvider>();
    provider.setServiceType(type);
    provider.runClassicSearch(term);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SearchProvider>();
    final tr = context.tr;

    final content = Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Classic Search Input
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _keywordCtrl,
                      textInputAction: TextInputAction.search,
                      onSubmitted: (v) => provider.runClassicSearch(v),
                      decoration: InputDecoration(
                        hintText: tr('search_hint'),
                        prefixIcon: const Icon(Icons.search_rounded),
                        suffixIcon: _keywordCtrl.text.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear_rounded, size: 18),
                                onPressed: () {
                                  _keywordCtrl.clear();
                                  provider.runClassicSearch('');
                                },
                              )
                            : null,
                        isDense: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () => provider.runClassicSearch(_keywordCtrl.text),
                    child: Text(tr('search_btn')),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Quick Search Chips + Filter Toggle
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 32,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          _quickChip('Da Nang', onTap: () => _applyQuickChip('Da Nang')),
                          const SizedBox(width: 6),
                          _quickChip('Hoi An', onTap: () => _applyQuickChip('Hoi An')),
                          const SizedBox(width: 6),
                          _quickChip('Resort', onTap: () => _applyQuickChip('', type: 'Resort')),
                          const SizedBox(width: 6),
                          _quickChip('Hotel', onTap: () => _applyQuickChip('', type: 'Hotel')),
                          const SizedBox(width: 6),
                          _quickChip('Restaurant', onTap: () => _applyQuickChip('', type: 'Restaurant')),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  TextButton.icon(
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      visualDensity: VisualDensity.compact,
                    ),
                    onPressed: () => setState(() => _showFilters = !_showFilters),
                    icon: Icon(_showFilters ? Icons.expand_less_rounded : Icons.tune_rounded, size: 17),
                    label: Text(
                      _showFilters ? tr('hide_filters') : tr('filters'),
                      style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),

              if (_showFilters) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.softSection,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: DropdownButtonFormField<String>(
                              initialValue: provider.serviceType,
                              isDense: true,
                              decoration: InputDecoration(
                                labelText: tr('category_type'),
                                contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                              ),
                              items: [
                                DropdownMenuItem(value: '', child: Text(tr('all_categories'))),
                                DropdownMenuItem(value: 'Hotel', child: Text(tr('hotels'))),
                                DropdownMenuItem(value: 'Restaurant', child: Text(tr('restaurants'))),
                                DropdownMenuItem(value: 'Resort', child: Text(tr('resorts'))),
                              ],
                              onChanged: (v) => provider.setServiceType(v ?? ''),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: DropdownButtonFormField<int?>(
                              initialValue: provider.locationId,
                              isDense: true,
                              decoration: InputDecoration(
                                labelText: tr('destination_region'),
                                contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                              ),
                              items: [
                                DropdownMenuItem<int?>(value: null, child: Text(tr('all_destinations'))),
                                ...provider.locations.map(
                                  (loc) => DropdownMenuItem<int?>(
                                    value: loc.locationId,
                                    child: Text(loc.locationName, overflow: TextOverflow.ellipsis),
                                  ),
                                ),
                              ],
                              onChanged: provider.setLocation,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: DropdownButtonFormField<int?>(
                              initialValue: provider.minStars,
                              isDense: true,
                              decoration: InputDecoration(
                                labelText: tr('min_rating'),
                                contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                              ),
                              items: [
                                DropdownMenuItem<int?>(value: null, child: Text(tr('any_rating'))),
                                const DropdownMenuItem<int?>(value: 5, child: Text('5★')),
                                const DropdownMenuItem<int?>(value: 4, child: Text('4★+')),
                                const DropdownMenuItem<int?>(value: 3, child: Text('3★+')),
                              ],
                              onChanged: provider.setMinStars,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              controller: _budgetCtrl,
                              keyboardType: TextInputType.number,
                              onChanged: provider.setMaxPrice,
                              decoration: InputDecoration(
                                labelText: tr('max_budget_usd'),
                                isDense: true,
                                contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: DropdownButtonFormField<String>(
                              initialValue: provider.sortBy,
                              isDense: true,
                              decoration: InputDecoration(
                                labelText: tr('sort_by'),
                                contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                              ),
                              items: [
                                DropdownMenuItem(value: 'recommended', child: Text(tr('sort_recommended'))),
                                DropdownMenuItem(value: 'price_asc', child: Text(tr('sort_price_low'))),
                                DropdownMenuItem(value: 'price_desc', child: Text(tr('sort_price_high'))),
                                DropdownMenuItem(value: 'rating', child: Text(tr('sort_rating'))),
                              ],
                              onChanged: (v) {
                                if (v != null) provider.setSortBy(v);
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          TextButton(
                            onPressed: () {
                              _keywordCtrl.clear();
                              _budgetCtrl.clear();
                              provider.resetFilters();
                            },
                            child: Text(tr('reset')),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        TabBar(
          controller: _tabCtrl,
          isScrollable: true,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textMuted,
          indicatorColor: AppColors.secondary,
          tabs: [
            Tab(text: '${tr('tab_all')} (${provider.totalCount})'),
            Tab(text: '${tr('tab_stays')} (${provider.services.length})'),
            Tab(text: '${tr('tab_tours')} (${provider.tours.length})'),
            Tab(text: '${tr('tab_spots')} (${provider.spots.length})'),
          ],
        ),
        Expanded(
          child: provider.isSearching
              ? LoadingWidget(message: tr('searching'))
              : (provider.error != null && provider.totalCount == 0)
                  ? ErrorStateWidget(
                      message: provider.error!,
                      onRetry: () => provider.runClassicSearch(_keywordCtrl.text, forceRefresh: true),
                    )
                  : TabBarView(
                      controller: _tabCtrl,
                      children: [
                        _buildAllResults(provider, tr),
                        _buildServicesList(provider, tr),
                        _buildToursList(provider, tr),
                        _buildSpotsList(provider, tr),
                      ],
                    ),
        ),
      ],
    );

    if (widget.embedded) return content;
    return Scaffold(appBar: AppBar(title: Text(tr('title_search'))), body: content);
  }

  Widget _quickChip(String label, {required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(50),
          border: Border.all(color: AppColors.border),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.primary),
        ),
      ),
    );
  }

  Widget _buildAllResults(SearchProvider provider, String Function(String) tr) {
    if (provider.totalCount == 0) {
      return EmptyStateWidget(
        title: tr('no_matching_results'),
        subtitle: tr('no_matching_subtitle'),
        actionLabel: tr('reset'),
        onAction: () {
          _keywordCtrl.clear();
          _budgetCtrl.clear();
          provider.resetFilters();
        },
      );
    }
    return RefreshIndicator(
      onRefresh: () => provider.runClassicSearch(_keywordCtrl.text, forceRefresh: true),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
        children: [
          if (provider.spots.isNotEmpty) ...[
            Text(tr('attractions_upper'), style: AppTheme.eyebrow()),
            const SizedBox(height: 8),
            ...provider.spots.take(4).map(_spotTile),
            const SizedBox(height: 12),
          ],
          if (provider.tours.isNotEmpty) ...[
            Text(tr('tours_upper'), style: AppTheme.eyebrow()),
            const SizedBox(height: 8),
            ...provider.tours.take(4).map(_tourTile),
            const SizedBox(height: 12),
          ],
          if (provider.services.isNotEmpty) ...[
            Text(tr('stays_upper'), style: AppTheme.eyebrow()),
            const SizedBox(height: 8),
            ...provider.services.take(4).map(_serviceTile),
          ],
        ],
      ),
    );
  }

  Widget _buildServicesList(SearchProvider provider, String Function(String) tr) {
    if (provider.services.isEmpty) {
      return EmptyStateWidget(title: tr('no_stays_found'));
    }
    return RefreshIndicator(
      onRefresh: () => provider.runClassicSearch(_keywordCtrl.text, forceRefresh: true),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
        children: provider.services.map(_serviceTile).toList(),
      ),
    );
  }

  Widget _buildToursList(SearchProvider provider, String Function(String) tr) {
    if (provider.tours.isEmpty) {
      return EmptyStateWidget(title: tr('no_tours_found'));
    }
    return RefreshIndicator(
      onRefresh: () => provider.runClassicSearch(_keywordCtrl.text, forceRefresh: true),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
        children: provider.tours.map(_tourTile).toList(),
      ),
    );
  }

  Widget _buildSpotsList(SearchProvider provider, String Function(String) tr) {
    if (provider.spots.isEmpty) {
      return EmptyStateWidget(title: tr('no_spots_found'));
    }
    return RefreshIndicator(
      onRefresh: () => provider.runClassicSearch(_keywordCtrl.text, forceRefresh: true),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
        children: provider.spots.map(_spotTile).toList(),
      ),
    );
  }

  Widget _spotTile(TouristSpot spot) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Card(
        child: ListTile(
          contentPadding: const EdgeInsets.all(10),
          leading: NetworkImageView(
            url: spot.resolvedThumbnail,
            width: 68,
            height: 68,
            borderRadius: BorderRadius.circular(10),
          ),
          title: Text(spot.spotName, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary)),
          subtitle: Text('${spot.locationName} • ${spot.categoryName}', style: const TextStyle(fontSize: 12.5)),
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: () => Navigator.pushNamed(context, AppRoutes.destinationDetail, arguments: spot.spotId),
        ),
      ),
    );
  }

  Widget _tourTile(TourModel tour) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Card(
        child: ListTile(
          contentPadding: const EdgeInsets.all(10),
          leading: NetworkImageView(
            url: tour.resolvedThumbnail,
            width: 68,
            height: 68,
            borderRadius: BorderRadius.circular(10),
          ),
          title: Text(tour.tourName, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary)),
          subtitle: Text('${tour.destinationLocationName} • ${tour.displayDuration} • ${AppHelpers.formatPrice(tour.displayPrice)}'),
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: () => Navigator.pushNamed(context, AppRoutes.tourDetail, arguments: tour.tourId),
        ),
      ),
    );
  }

  Widget _serviceTile(ServiceProviderModel service) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Card(
        child: ListTile(
          contentPadding: const EdgeInsets.all(10),
          leading: NetworkImageView(
            url: service.resolvedThumbnail,
            width: 68,
            height: 68,
            borderRadius: BorderRadius.circular(10),
          ),
          title: Text(service.providerName, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary)),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${service.serviceType} • ${service.locationName}', style: const TextStyle(fontSize: 12.5)),
              const SizedBox(height: 2),
              RatingStars(rating: service.starRating.toDouble(), size: 13),
            ],
          ),
          trailing: Text(
            AppHelpers.formatPrice(service.minPrice),
            style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.secondaryDark),
          ),
          onTap: () => Navigator.pushNamed(context, AppRoutes.serviceDetail, arguments: service.providerId),
        ),
      ),
    );
  }
}
