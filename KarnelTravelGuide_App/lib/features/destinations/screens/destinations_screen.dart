import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/route_names.dart';
import '../../../app/theme.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../shared/widgets/empty_state_widget.dart';
import '../../../shared/widgets/error_state_widget.dart';
import '../../../shared/widgets/loading_widget.dart';
import '../../../shared/widgets/network_image_view.dart';
import '../../../shared/widgets/pagination_bar.dart';
import '../../../shared/widgets/rating_stars.dart';
import '../providers/destinations_provider.dart';

class DestinationsScreen extends StatefulWidget {
  const DestinationsScreen({super.key, this.initialKeyword, this.embedded = false});

  final String? initialKeyword;
  final bool embedded;

  @override
  State<DestinationsScreen> createState() => _DestinationsScreenState();
}

class _DestinationsScreenState extends State<DestinationsScreen> {
  static const int _pageSize = 10;
  final _searchCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  int _currentPage = 1;

  @override
  void initState() {
    super.initState();
    if (widget.initialKeyword != null) {
      _searchCtrl.text = widget.initialKeyword!;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DestinationsProvider>().loadAll(initialKeyword: widget.initialKeyword);
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DestinationsProvider>();
    final spots = provider.filteredSpots;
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
                  hintText: tr('dest_search_hint'),
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _searchCtrl.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear_rounded),
                          onPressed: () {
                            _searchCtrl.clear();
                            provider.setKeyword('');
                          },
                        )
                      : null,
                  isDense: true,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<int?>(
                      initialValue: provider.locationId,
                      isExpanded: true,
                      isDense: true,
                      decoration: InputDecoration(
                        labelText: tr('location_label'),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      ),
                      items: [
                        DropdownMenuItem<int?>(
                          value: null,
                          child: Text(tr('all_locations'), overflow: TextOverflow.ellipsis, maxLines: 1),
                        ),
                        ...provider.locations.map(
                          (loc) => DropdownMenuItem<int?>(
                            value: loc.locationId,
                            child: Text(loc.locationName, overflow: TextOverflow.ellipsis, maxLines: 1),
                          ),
                        ),
                      ],
                      onChanged: provider.setLocation,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: DropdownButtonFormField<int?>(
                      initialValue: provider.categoryId,
                      isExpanded: true,
                      isDense: true,
                      decoration: InputDecoration(
                        labelText: tr('category_type'),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      ),
                      items: [
                        DropdownMenuItem<int?>(
                          value: null,
                          child: Text(tr('all_types'), overflow: TextOverflow.ellipsis, maxLines: 1),
                        ),
                        ...provider.categories.map(
                          (cat) => DropdownMenuItem<int?>(
                            value: cat.categoryId,
                            child: Text(cat.categoryName, overflow: TextOverflow.ellipsis, maxLines: 1),
                          ),
                        ),
                      ],
                      onChanged: provider.setCategory,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      '${spots.length} ${tr('destinations_found')}',
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: AppColors.textMuted, fontSize: 12.5, fontWeight: FontWeight.w600),
                    ),
                  ),
                  Row(
                    children: [
                      DropdownButton<String>(
                        value: provider.sortBy,
                        underline: const SizedBox(),
                        style: const TextStyle(color: AppColors.primary, fontSize: 12.5, fontWeight: FontWeight.w600),
                        items: [
                          DropdownMenuItem(value: 'recommended', child: Text(tr('recommended'))),
                          DropdownMenuItem(value: 'az', child: Text(tr('name_az'))),
                          DropdownMenuItem(value: 'za', child: Text(tr('name_za'))),
                        ],
                        onChanged: (v) {
                          if (v != null) provider.setSortBy(v);
                        },
                      ),
                      TextButton(
                        onPressed: () {
                          _searchCtrl.clear();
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
              ? LoadingWidget(message: tr('loading_destinations'))
              : provider.error != null
                  ? ErrorStateWidget(message: provider.error!, onRetry: provider.loadAll)
                  : spots.isEmpty
                      ? EmptyStateWidget(
                          title: tr('no_dest_match'),
                          actionLabel: tr('reset_filters'),
                          onAction: () {
                            _searchCtrl.clear();
                            provider.resetFilters();
                          },
                        )
                      : RefreshIndicator(
                          onRefresh: provider.loadAll,
                          child: Builder(
                            builder: (context) {
                              final totalPages = (spots.length / _pageSize).ceil().clamp(1, 9999);
                              final safePage = _currentPage.clamp(1, totalPages);
                              final start = (safePage - 1) * _pageSize;
                              final pageItems = spots.skip(start).take(_pageSize).toList();
                              final hasPagination = spots.length > _pageSize;

                              return ListView.separated(
                                controller: _scrollCtrl,
                                padding: const EdgeInsets.fromLTRB(16, 4, 16, 80),
                                itemCount: pageItems.length + (hasPagination ? 1 : 0),
                                separatorBuilder: (_, _) => const SizedBox(height: 12),
                                itemBuilder: (context, index) {
                                  if (hasPagination && index == pageItems.length) {
                                    return PaginationBar(
                                      currentPage: safePage,
                                      totalItems: spots.length,
                                      pageSize: _pageSize,
                                      onPageChanged: (page) {
                                        setState(() => _currentPage = page);
                                        if (_scrollCtrl.hasClients) {
                                          _scrollCtrl.animateTo(0, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
                                        }
                                      },
                                    );
                                  }
                                  final spot = pageItems[index];
                                  final saved = provider.isSaved(spot.spotId);
                                  return Card(
                                    clipBehavior: Clip.antiAlias,
                                    child: InkWell(
                                      onTap: () => Navigator.pushNamed(
                                        context,
                                        AppRoutes.destinationDetail,
                                        arguments: spot.spotId,
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Stack(
                                            children: [
                                              NetworkImageView(url: spot.resolvedThumbnail, height: 175, width: double.infinity),
                                              if (spot.categoryName.isNotEmpty)
                                                Positioned(
                                                  top: 10,
                                                  left: 10,
                                                  child: Container(
                                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                    decoration: BoxDecoration(
                                                      color: AppColors.primary.withValues(alpha: 0.85),
                                                      borderRadius: BorderRadius.circular(50),
                                                    ),
                                                    child: Text(
                                                      spot.categoryName,
                                                      style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
                                                    ),
                                                  ),
                                                ),
                                              Positioned(
                                                top: 8,
                                                right: 8,
                                                child: CircleAvatar(
                                                  radius: 18,
                                                  backgroundColor: Colors.white.withValues(alpha: 0.9),
                                                  child: IconButton(
                                                    padding: EdgeInsets.zero,
                                                    icon: Icon(
                                                      saved ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                                                      color: saved ? AppColors.error : AppColors.primary,
                                                      size: 18,
                                                    ),
                                                    onPressed: () => provider.toggleSaved(spot.spotId),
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
                                                      child: Row(
                                                        children: [
                                                          const Icon(Icons.location_on_outlined, size: 15, color: AppColors.secondaryDark),
                                                          const SizedBox(width: 4),
                                                          Flexible(
                                                            child: Text(
                                                              spot.locationName.isNotEmpty ? spot.locationName : 'Vietnam',
                                                              overflow: TextOverflow.ellipsis,
                                                              style: const TextStyle(color: AppColors.secondaryDark, fontSize: 12.5, fontWeight: FontWeight.w600),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    const SizedBox(width: 8),
                                                    RatingStars(rating: spot.rating, showLabel: true, size: 14),
                                                  ],
                                                ),
                                                const SizedBox(height: 6),
                                                Text(spot.spotName, style: AppTheme.editorialHeading(fontSize: 18)),
                                                if (spot.shortSummary.isNotEmpty) ...[
                                                  const SizedBox(height: 5),
                                                  Text(
                                                    spot.shortSummary,
                                                    maxLines: 2,
                                                    overflow: TextOverflow.ellipsis,
                                                    style: const TextStyle(color: AppColors.textMuted, fontSize: 13, height: 1.4),
                                                  ),
                                                ],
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
    return Scaffold(appBar: AppBar(title: Text(tr('title_explore'))), body: body);
  }
}