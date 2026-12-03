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
import '../providers/tours_provider.dart';

class ToursScreen extends StatefulWidget {
  const ToursScreen({super.key, this.initialKeyword, this.embedded = false});

  final String? initialKeyword;
  final bool embedded;

  @override
  State<ToursScreen> createState() => _ToursScreenState();
}

class _ToursScreenState extends State<ToursScreen> {
  static const int _pageSize = 10;
  final _searchCtrl = TextEditingController();
  final _budgetCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  int _currentPage = 1;

  @override
  void initState() {
    super.initState();
    if (widget.initialKeyword != null) _searchCtrl.text = widget.initialKeyword!;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ToursProvider>().loadTours(initialKeyword: widget.initialKeyword);
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _budgetCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ToursProvider>();
    final tours = provider.filteredTours;
    final tr = context.tr;

    final body = Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Column(
            children: [
              TextField(
                controller: _searchCtrl,
                onChanged: provider.setKeyword,
                decoration: InputDecoration(
                  hintText: tr('tours_search_hint'),
                  prefixIcon: const Icon(Icons.search_rounded),
                  isDense: true,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: DropdownButtonFormField<int?>(
                      initialValue: provider.destinationId,
                      isDense: true,
                      decoration: InputDecoration(
                        labelText: tr('destination_region'),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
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
                      onChanged: provider.setDestination,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 2,
                    child: TextField(
                      controller: _budgetCtrl,
                      keyboardType: TextInputType.number,
                      onChanged: provider.setMaxBudget,
                      decoration: InputDecoration(
                        labelText: tr('max_budget_usd'),
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('${tours.length} ${tr('tours_available')}', style: const TextStyle(color: AppColors.textMuted, fontSize: 12.5, fontWeight: FontWeight.w600)),
                  Row(
                    children: [
                      DropdownButton<String>(
                        value: provider.sortBy,
                        underline: const SizedBox(),
                        style: const TextStyle(color: AppColors.primary, fontSize: 12.5, fontWeight: FontWeight.w600),
                        items: [
                          DropdownMenuItem(value: 'recommended', child: Text(tr('recommended'))),
                          DropdownMenuItem(value: 'price_asc', child: Text(tr('sort_price_low'))),
                          DropdownMenuItem(value: 'price_desc', child: Text(tr('sort_price_high'))),
                          DropdownMenuItem(value: 'az', child: Text(tr('name_az'))),
                        ],
                        onChanged: (v) {
                          if (v != null) provider.setSortBy(v);
                        },
                      ),
                      TextButton(
                        onPressed: () {
                          _searchCtrl.clear();
                          _budgetCtrl.clear();
                          provider.resetFilters();
                        },
                        child: Text(tr('reset'), style: const TextStyle(fontSize: 12.5)),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: provider.isLoading
              ? LoadingWidget(message: tr('loading_tours'))
              : provider.error != null
                  ? ErrorStateWidget(message: provider.error!, onRetry: provider.loadTours)
                  : tours.isEmpty
                      ? EmptyStateWidget(
                          title: tr('no_tours_match'),
                          actionLabel: tr('reset_filters'),
                          onAction: () {
                            _searchCtrl.clear();
                            _budgetCtrl.clear();
                            provider.resetFilters();
                          },
                        )
                      : RefreshIndicator(
                          onRefresh: provider.loadTours,
                          child: Builder(
                            builder: (context) {
                              final totalPages = (tours.length / _pageSize).ceil().clamp(1, 9999);
                              final safePage = _currentPage.clamp(1, totalPages);
                              final start = (safePage - 1) * _pageSize;
                              final pageItems = tours.skip(start).take(_pageSize).toList();
                              final hasPagination = tours.length > _pageSize;

                              return ListView.separated(
                                controller: _scrollCtrl,
                                padding: const EdgeInsets.fromLTRB(16, 4, 16, 80),
                                itemCount: pageItems.length + (hasPagination ? 1 : 0),
                                separatorBuilder: (_, _) => const SizedBox(height: 12),
                                itemBuilder: (context, index) {
                                  if (hasPagination && index == pageItems.length) {
                                    return PaginationBar(
                                      currentPage: safePage,
                                      totalItems: tours.length,
                                      pageSize: _pageSize,
                                      onPageChanged: (page) {
                                        setState(() => _currentPage = page);
                                        if (_scrollCtrl.hasClients) {
                                          _scrollCtrl.animateTo(0, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
                                        }
                                      },
                                    );
                                  }
                                  final tour = pageItems[index];
                                  return Card(
                                    clipBehavior: Clip.antiAlias,
                                    child: InkWell(
                                      onTap: () => Navigator.pushNamed(context, AppRoutes.tourDetail, arguments: tour.tourId),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Stack(
                                            children: [
                                              NetworkImageView(url: tour.resolvedThumbnail, height: 180, width: double.infinity),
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
                                                    tour.displayDuration,
                                                    style: const TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w700),
                                                  ),
                                                ),
                                              ),
                                              if (tour.isOnSale)
                                                Positioned(
                                                  top: 10,
                                                  right: 10,
                                                  child: Container(
                                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                    decoration: BoxDecoration(
                                                      color: AppColors.accent,
                                                      borderRadius: BorderRadius.circular(50),
                                                    ),
                                                    child: Text(
                                                      tr('special_offer'),
                                                      style: const TextStyle(color: Colors.white, fontSize: 10.5, fontWeight: FontWeight.w700),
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
                                                Text(
                                                  '${tour.departureLocationName.isNotEmpty ? "${tour.departureLocationName} → " : ""}${tour.destinationLocationName}',
                                                  style: const TextStyle(color: AppColors.secondaryDark, fontSize: 12.5, fontWeight: FontWeight.w600),
                                                ),
                                                const SizedBox(height: 4),
                                                Text(tour.tourName, style: AppTheme.editorialHeading(fontSize: 18)),
                                                if (tour.shortIntro.isNotEmpty) ...[
                                                  const SizedBox(height: 5),
                                                  Text(
                                                    tour.shortIntro,
                                                    maxLines: 2,
                                                    overflow: TextOverflow.ellipsis,
                                                    style: const TextStyle(color: AppColors.textMuted, fontSize: 13, height: 1.4),
                                                  ),
                                                ],
                                                const SizedBox(height: 10),
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        if (tour.isOnSale && tour.standardPrice > tour.displayPrice)
                                                          Text(
                                                            AppHelpers.formatPrice(tour.standardPrice),
                                                            style: const TextStyle(
                                                              decoration: TextDecoration.lineThrough,
                                                              color: AppColors.textMuted,
                                                              fontSize: 12,
                                                            ),
                                                          ),
                                                        Text(
                                                          '${AppHelpers.formatPrice(tour.displayPrice)} / ${tr('per_guest')}',
                                                          style: const TextStyle(
                                                            fontWeight: FontWeight.w700,
                                                            color: AppColors.primary,
                                                            fontSize: 16,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    ElevatedButton(
                                                      onPressed: () => Navigator.pushNamed(context, AppRoutes.tourDetail, arguments: tour.tourId),
                                                      style: ElevatedButton.styleFrom(
                                                        backgroundColor: AppColors.secondary,
                                                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                                                      ),
                                                      child: Text(tr('view_details')),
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
    );

    if (widget.embedded) return body;
    return Scaffold(appBar: AppBar(title: Text(tr('guided_tours_title'))), body: body);
  }
}
