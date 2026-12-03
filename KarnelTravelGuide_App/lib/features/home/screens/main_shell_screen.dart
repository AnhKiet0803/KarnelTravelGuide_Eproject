import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/route_names.dart';
import '../../../app/theme.dart';
import '../../../core/localization/app_localizations.dart';
import '../../assistant/screens/assistant_sheet.dart';
import '../../auth/providers/auth_provider.dart';
import '../../booking/providers/booking_provider.dart';
import '../../booking/screens/my_bookings_screen.dart';
import '../../destinations/screens/destinations_screen.dart';
import '../../profile/providers/notifications_provider.dart';
import '../../profile/screens/profile_screen.dart';
import '../../search/screens/search_screen.dart';
import 'home_screen.dart';

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _currentIndex = 0;

  static const _titleKeys = [
    'title_home',
    'title_explore',
    'title_search',
    'title_bookings',
    'title_profile',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final auth = context.read<AuthProvider>();
      await auth.initialize();
      if (mounted && auth.isAuthenticated) {
        context.read<NotificationsProvider>().refreshUnreadCount();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final unread = context.watch<NotificationsProvider>().unreadCount;
    final tr = context.tr;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 12,
        title: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.flight_takeoff_rounded, color: AppColors.primary, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                tr(_titleKeys[_currentIndex]),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: tr('promotions'),
            icon: const Icon(Icons.local_offer_outlined),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.promotions),
          ),
          IconButton(
            tooltip: tr('notifications'),
            icon: Badge(
              isLabelVisible: auth.isAuthenticated && unread > 0,
              label: Text('$unread'),
              child: const Icon(Icons.notifications_none_rounded),
            ),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.notifications),
          ),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: const [
          HomeScreen(),
          DestinationsScreen(embedded: true),
          SearchScreen(embedded: true),
          MyBookingsScreen(embedded: true),
          ProfileScreen(embedded: true),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => AssistantSheet.show(context),
        backgroundColor: AppColors.secondary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.auto_awesome_rounded, size: 20),
        label: Text(tr('ask_ai'), style: const TextStyle(fontWeight: FontWeight.w700)),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() => _currentIndex = index);
          if (index == 3 && auth.isAuthenticated) {
            context.read<BookingProvider>().loadMyBookings();
          }
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home_rounded),
            label: tr('nav_home'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.explore_outlined),
            selectedIcon: const Icon(Icons.explore_rounded),
            label: tr('nav_explore'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.search_rounded),
            selectedIcon: const Icon(Icons.saved_search_rounded),
            label: tr('nav_search'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.confirmation_number_outlined),
            selectedIcon: const Icon(Icons.confirmation_number_rounded),
            label: tr('nav_bookings'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline_rounded),
            selectedIcon: const Icon(Icons.person_rounded),
            label: tr('nav_profile'),
          ),
        ],
      ),
    );
  }
}
