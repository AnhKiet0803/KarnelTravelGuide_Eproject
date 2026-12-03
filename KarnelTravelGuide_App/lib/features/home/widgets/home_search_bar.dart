import 'package:flutter/material.dart';
import '../../../app/route_names.dart';
import '../../../app/theme.dart';
import '../../../core/localization/app_localizations.dart';

class HomeSearchBar extends StatefulWidget {
  const HomeSearchBar({super.key});

  @override
  State<HomeSearchBar> createState() => _HomeSearchBarState();
}

class _HomeSearchBarState extends State<HomeSearchBar> {
  static const _tabs = [
    ('search_tab_destinations', Icons.place_outlined),
    ('search_tab_tours', Icons.map_outlined),
    ('search_tab_hotels', Icons.hotel_outlined),
    ('search_tab_restaurants', Icons.restaurant_outlined),
    ('search_tab_resorts', Icons.beach_access_outlined),
    ('search_tab_transport', Icons.directions_bus_outlined),
  ];

  int _selectedTab = 0;
  final _queryCtrl = TextEditingController();

  @override
  void dispose() {
    _queryCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    final q = _queryCtrl.text.trim();
    switch (_selectedTab) {
      case 0:
        Navigator.pushNamed(context, AppRoutes.destinations, arguments: q);
      case 1:
        Navigator.pushNamed(context, AppRoutes.tours, arguments: q);
      case 2:
        Navigator.pushNamed(context, AppRoutes.services, arguments: {'type': 'Hotel', 'keyword': q});
      case 3:
        Navigator.pushNamed(context, AppRoutes.services, arguments: {'type': 'Restaurant', 'keyword': q});
      case 4:
        Navigator.pushNamed(context, AppRoutes.services, arguments: {'type': 'Resort', 'keyword': q});
      case 5:
        Navigator.pushNamed(context, AppRoutes.transport, arguments: q);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _tabs.length,
              separatorBuilder: (_, _) => const SizedBox(width: 6),
              itemBuilder: (context, index) {
                final (labelKey, icon) = _tabs[index];
                final active = _selectedTab == index;
                return GestureDetector(
                  onTap: () => setState(() => _selectedTab = index),
                  onDoubleTap: () {
                    setState(() => _selectedTab = index);
                    _submit();
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: active ? AppColors.primary : AppColors.softSection,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(icon, size: 15, color: active ? Colors.white : AppColors.primary),
                        const SizedBox(width: 5),
                        Text(
                          tr(labelKey),
                          style: TextStyle(
                            color: active ? Colors.white : AppColors.primary,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _queryCtrl,
                  textInputAction: TextInputAction.search,
                  onSubmitted: (_) => _submit(),
                  decoration: InputDecoration(
                    hintText: '${tr('search_btn')} ${tr(_tabs[_selectedTab].$1).toLowerCase()}...',
                    prefixIcon: const Icon(Icons.search_rounded, size: 20),
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.secondary,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
                child: Text(tr('go')),
              ),
            ],
          ),
        ],
      ),
    );
  }
}