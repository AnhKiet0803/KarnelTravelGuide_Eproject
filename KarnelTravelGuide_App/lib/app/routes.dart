import 'package:flutter/material.dart';
import '../features/auth/screens/forgot_password_screen.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/auth/screens/register_screen.dart';
import '../features/auth/screens/reset_password_screen.dart';
import '../features/booking/screens/booking_screen.dart';
import '../features/booking/screens/my_bookings_screen.dart';
import '../features/booking/screens/voucher_screen.dart';
import '../features/destinations/screens/destination_detail_screen.dart';
import '../features/destinations/screens/destinations_screen.dart';
import '../features/home/screens/main_shell_screen.dart';
import '../features/info/screens/about_screen.dart';
import '../features/info/screens/contact_screen.dart';
import '../features/info/screens/feedback_screen.dart';
import '../features/profile/screens/change_password_screen.dart';
import '../features/profile/screens/notifications_screen.dart';
import '../features/profile/screens/profile_screen.dart';
import '../features/promotions/screens/promotions_screen.dart';
import '../features/search/screens/search_screen.dart';
import '../features/services/screens/service_detail_screen.dart';
import '../features/services/screens/services_screen.dart';
import '../features/tours/screens/tour_detail_screen.dart';
import '../features/tours/screens/tours_screen.dart';
import '../features/transport/screens/transport_screen.dart';
import 'route_names.dart';

class AppRouter {
  AppRouter._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final args = settings.arguments;

    switch (settings.name) {
      case AppRoutes.main:
        return MaterialPageRoute(builder: (_) => const MainShellScreen());
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case AppRoutes.register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case AppRoutes.forgotPassword:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());
      case AppRoutes.resetPassword:
        return MaterialPageRoute(
          builder: (_) => ResetPasswordScreen(initialToken: args is String ? args : null),
        );
      case AppRoutes.profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case AppRoutes.changePassword:
        return MaterialPageRoute(builder: (_) => const ChangePasswordScreen());
      case AppRoutes.notifications:
        return MaterialPageRoute(builder: (_) => const NotificationsScreen());
      case AppRoutes.destinations:
        return MaterialPageRoute(
          builder: (_) => DestinationsScreen(initialKeyword: args is String ? args : null),
        );
      case AppRoutes.destinationDetail:
        return MaterialPageRoute(
          builder: (_) => DestinationDetailScreen(spotId: args is int ? args : 0),
        );
      case AppRoutes.tours:
        return MaterialPageRoute(
          builder: (_) => ToursScreen(initialKeyword: args is String ? args : null),
        );
      case AppRoutes.tourDetail:
        return MaterialPageRoute(
          builder: (_) => TourDetailScreen(tourId: args is int ? args : 0),
        );
      case AppRoutes.services:
        String? type;
        String? keyword;
        if (args is String) {
          type = args;
        } else if (args is Map<String, dynamic>) {
          type = args['type']?.toString();
          keyword = args['keyword']?.toString();
        }
        return MaterialPageRoute(
          builder: (_) => ServicesScreen(initialType: type, initialKeyword: keyword),
        );
      case AppRoutes.serviceDetail:
        return MaterialPageRoute(
          builder: (_) => ServiceDetailScreen(providerId: args is int ? args : 0),
        );
      case AppRoutes.transport:
        return MaterialPageRoute(
          builder: (_) => TransportScreen(initialKeyword: args is String ? args : null),
        );
      case AppRoutes.promotions:
        return MaterialPageRoute(builder: (_) => const PromotionsScreen());
      case AppRoutes.search:
        return MaterialPageRoute(
          builder: (_) => SearchScreen(initialQuery: args is String ? args : null),
        );
      case AppRoutes.booking:
        return MaterialPageRoute(
          builder: (_) => BookingScreen(args: args is Map<String, dynamic> ? args : null),
        );
      case AppRoutes.myBookings:
        return MaterialPageRoute(builder: (_) => const MyBookingsScreen());
      case AppRoutes.voucher:
        return MaterialPageRoute(
          builder: (_) => VoucherScreen(bookingCode: args?.toString() ?? ''),
        );
      case AppRoutes.about:
        return MaterialPageRoute(builder: (_) => const AboutScreen());
      case AppRoutes.contact:
        return MaterialPageRoute(builder: (_) => const ContactScreen());
      case AppRoutes.feedback:
        String targetType = 'GENERAL';
        int? targetId;
        if (args is Map<String, dynamic>) {
          targetType = args['targetType']?.toString() ?? 'GENERAL';
          targetId = args['targetId'] is int ? args['targetId'] as int : null;
        }
        return MaterialPageRoute(
          builder: (_) => FeedbackScreen(targetType: targetType, targetId: targetId),
        );
      default:
        return MaterialPageRoute(builder: (_) => const MainShellScreen());
    }
  }
}
