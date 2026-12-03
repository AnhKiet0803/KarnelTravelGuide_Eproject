import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/route_names.dart';
import '../../../app/theme.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/utils/helpers.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/empty_state_widget.dart';
import '../../../shared/widgets/error_state_widget.dart';
import '../../../shared/widgets/loading_widget.dart';
import '../../../shared/widgets/pagination_bar.dart';
import '../providers/transport_provider.dart';

class TransportScreen extends StatefulWidget {
  const TransportScreen({super.key, this.initialKeyword});

  final String? initialKeyword;

  @override
  State<TransportScreen> createState() => _TransportScreenState();
}

class _TransportScreenState extends State<TransportScreen> {
  static const int _pageSize = 10;
  static const _vehicleTypes = ['All', 'Limousine', 'Sleeper Bus', 'Tourist Car'];
  final _fromCtrl = TextEditingController();
  final _toCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  int _currentPage = 1;

  @override
  void initState() {
    super.initState();
    if (widget.initialKeyword != null) _fromCtrl.text = widget.initialKeyword!;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TransportProvider>().loadSchedules(initialKeyword: widget.initialKeyword);
    });
  }

  @override
  void dispose() {
    _fromCtrl.dispose();
    _toCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TransportProvider>();
    final schedules = provider.filteredSchedules;
    final tr = context.tr;

    return Scaffold(
      appBar: AppBar(title: Text(tr('transport_title'))),
      body: Column(
        children: [
          SizedBox(
            height: 46,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              scrollDirection: Axis.horizontal,
              itemCount: _vehicleTypes.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, index) {
                final type = _vehicleTypes[index];
                final active = provider.vehicleType == type;
                return ChoiceChip(
                  label: Text(type == 'All' ? tr('all_vehicles') : type),
                  selected: active,
                  labelStyle: TextStyle(
                    color: active ? Colors.white : AppColors.text,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) => provider.setVehicleType(type),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _fromCtrl,
                        onChanged: provider.setFromCity,
                        decoration: InputDecoration(
                          labelText: tr('from'),
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.swap_horiz_rounded, color: AppColors.secondaryDark),
                      onPressed: () {
                        provider.swapCities();
                        final tmp = _fromCtrl.text;
                        _fromCtrl.text = _toCtrl.text;
                        _toCtrl.text = tmp;
                      },
                    ),
                    Expanded(
                      child: TextField(
                        controller: _toCtrl,
                        onChanged: provider.setToCity,
                        decoration: InputDecoration(
                          labelText: tr('to'),
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${schedules.length} ${tr('schedules_found')}', style: const TextStyle(color: AppColors.textMuted, fontSize: 12.5, fontWeight: FontWeight.w600)),
                    DropdownButton<String>(
                      value: provider.sortBy,
                      underline: const SizedBox(),
                      style: const TextStyle(color: AppColors.primary, fontSize: 12.5, fontWeight: FontWeight.w600),
                      items: [
                        DropdownMenuItem(value: 'recommended', child: Text(tr('recommended'))),
                        DropdownMenuItem(value: 'price_asc', child: Text(tr('lowest_price'))),
                        DropdownMenuItem(value: 'price_desc', child: Text(tr('highest_price'))),
                        DropdownMenuItem(value: 'earliest', child: Text(tr('earliest_departure'))),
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
                ? LoadingWidget(message: tr('loading_schedules'))
                : provider.error != null
                    ? ErrorStateWidget(message: provider.error!, onRetry: provider.loadSchedules)
                    : schedules.isEmpty
                        ? EmptyStateWidget(
                            icon: Icons.directions_bus_outlined,
                            title: tr('no_schedules_found'),
                            actionLabel: tr('reset_filters'),
                            onAction: () {
                              _fromCtrl.clear();
                              _toCtrl.clear();
                              provider.resetFilters();
                            },
                          )
                        : RefreshIndicator(
                            onRefresh: provider.loadSchedules,
                            child: Builder(
                              builder: (context) {
                                final totalPages = (schedules.length / _pageSize).ceil().clamp(1, 9999);
                                final safePage = _currentPage.clamp(1, totalPages);
                                final start = (safePage - 1) * _pageSize;
                                final pageItems = schedules.skip(start).take(_pageSize).toList();
                                final hasPagination = schedules.length > _pageSize;

                                return ListView.separated(
                                  controller: _scrollCtrl,
                                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
                                  itemCount: pageItems.length + (hasPagination ? 1 : 0),
                                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                                  itemBuilder: (context, index) {
                                    if (hasPagination && index == pageItems.length) {
                                      return PaginationBar(
                                        currentPage: safePage,
                                        totalItems: schedules.length,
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
                                      child: Padding(
                                        padding: const EdgeInsets.all(14),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Container(
                                                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                                                  decoration: BoxDecoration(
                                                    color: AppColors.primaryLight,
                                                    borderRadius: BorderRadius.circular(50),
                                                  ),
                                                  child: Text(
                                                    item.vehicleType,
                                                    style: const TextStyle(color: AppColors.primary, fontSize: 11.5, fontWeight: FontWeight.w700),
                                                  ),
                                                ),
                                                const SizedBox(width: 8),
                                                Expanded(
                                                  child: Text(
                                                    item.vehicleName,
                                                    maxLines: 1,
                                                    overflow: TextOverflow.ellipsis,
                                                    style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary),
                                                  ),
                                                ),
                                                Text(
                                                  AppHelpers.formatPrice(item.ticketPrice),
                                                  style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.secondaryDark, fontSize: 16),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 10),
                                            Row(
                                              children: [
                                                Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      item.departureTime.isNotEmpty ? item.departureTime : '08:00',
                                                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: AppColors.primary),
                                                    ),
                                                    Text(item.departureLocationName, style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
                                                  ],
                                                ),
                                                Expanded(
                                                  child: Column(
                                                    children: [
                                                      if (item.durationLabel.isNotEmpty)
                                                        Text(item.durationLabel, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
                                                      const Padding(
                                                        padding: EdgeInsets.symmetric(horizontal: 10),
                                                        child: Divider(color: AppColors.secondary),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Column(
                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                  children: [
                                                    Text(
                                                      item.arrivalTime.isNotEmpty ? item.arrivalTime : '12:00',
                                                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: AppColors.primary),
                                                    ),
                                                    Text(item.destinationLocationName, style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
                                                  ],
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 10),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(
                                                  '${AppHelpers.formatDate(item.departureDate)} • ${item.availableSeats} ${tr('seats_left')}',
                                                  style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
                                                ),
                                                AppButton(
                                                  label: tr('book_ticket'),
                                                  fullWidth: false,
                                                  height: 38,
                                                  pill: true,
                                                  variant: AppButtonVariant.secondary,
                                                  onPressed: item.availableSeats > 0
                                                      ? () => Navigator.pushNamed(
                                                            context,
                                                            AppRoutes.booking,
                                                            arguments: {
                                                              'type': 'TRANSPORT',
                                                              'schedule': item,
                                                            },
                                                          )
                                                      : null,
                                                ),
                                              ],
                                            ),
                                            ExpansionTile(
                                              tilePadding: EdgeInsets.zero,
                                              title: Text(tr('trip_details_policy'), style: const TextStyle(fontSize: 12.5, color: AppColors.primary, fontWeight: FontWeight.w600)),
                                              children: [
                                                Align(
                                                  alignment: Alignment.centerLeft,
                                                  child: Wrap(
                                                    spacing: 6,
                                                    runSpacing: 6,
                                                    children: item.amenities.map((a) => Chip(label: Text(a, style: const TextStyle(fontSize: 11)))).toList(),
                                                  ),
                                                ),
                                                const SizedBox(height: 6),
                                                Align(
                                                  alignment: Alignment.centerLeft,
                                                  child: Text(item.policy, style: const TextStyle(color: AppColors.textMuted, fontSize: 12.5)),
                                                ),
                                              ],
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
