import 'package:flutter/foundation.dart';

class ApiConstants {
  ApiConstants._();

  static const String _definedBaseUrl = String.fromEnvironment('API_BASE_URL');

  static String get baseUrl {
    if (_definedBaseUrl.isNotEmpty) {
      return _definedBaseUrl.replaceAll(RegExp(r'/+$'), '');
    }
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      // 10.0.2.2 is the host machine as seen from the Android emulator.
      // For a physical device pass --dart-define=API_BASE_URL=http://<PC-LAN-IP>:5161/api
      return 'http://10.0.2.2:5161/api';
    }
    return 'http://localhost:5161/api';
  }

  static String get serverOrigin {
    final url = baseUrl;
    if (url.endsWith('/api')) {
      return url.substring(0, url.length - 4);
    }
    return url;
  }

  static String resolveImageUrl(String? rawUrl, {String? fallback}) {
    final value = rawUrl?.trim() ?? '';
    if (value.isEmpty) {
      return fallback ?? '';
    }
    if (value.startsWith('http://') || value.startsWith('https://')) {
      return value;
    }
    if (value.startsWith('/uploads')) {
      return '$serverOrigin$value';
    }
    if (value.startsWith('/')) {
      return '$serverOrigin$value';
    }
    return '$serverOrigin/$value';
  }

  // Auth
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String me = '/auth/me';
  static const String profile = '/auth/profile';
  static const String changePassword = '/auth/change-password';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';

  // Tourist Spots & Locations
  static const String touristSpots = '/touristspots';
  static const String featuredSpots = '/touristspots/featured';
  static const String locations = '/locations';
  static const String categoryTypes = '/categorytypes';

  // Tours
  static const String tours = '/tours';

  // Service Providers (Hotels, Restaurants, Resorts)
  static const String serviceProviders = '/serviceproviders';

  // Transport
  static const String transportRoutes = '/transport/routes';
  static const String vehicles = '/vehicles';
  static const String transportSchedules = '/transport/schedules';

  // Promotions
  static const String promotions = '/promotions';
  static const String checkPromotion = '/promotions/check';

  // Bookings & PayPal
  static const String bookings = '/bookings';
  static const String myBookings = '/bookings/my-bookings';
  static const String paypalCreateOrder = '/paypal/create-order';
  static const String paypalCaptureOrder = '/paypal/capture-order';

  // Notifications
  static const String notifications = '/notifications';
  static const String unreadNotificationCount = '/notifications/unread-count';
  static const String markAllNotificationsRead = '/notifications/mark-all-read';

  // Public (Contact & Feedback)
  static const String contacts = '/contacts';
  static const String feedbacks = '/feedbacks';

  // AI Features
  static const String recommendations = '/recommendations';
  static const String recommendationsView = '/recommendations/view';
  static const String recommendationsSearch = '/recommendations/search';
  static const String assistantAsk = '/assistant/ask';
}
