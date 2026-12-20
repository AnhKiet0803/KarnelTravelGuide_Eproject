import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_constants.dart';
import '../core/network/api_client.dart';
import '../core/storage/local_storage.dart';
import 'locale_provider.dart';
import '../features/assistant/providers/assistant_provider.dart';
import '../features/auth/providers/auth_provider.dart';
import '../features/booking/providers/booking_provider.dart';
import '../features/destinations/providers/destinations_provider.dart';
import '../features/home/providers/home_provider.dart';
import '../features/info/providers/info_provider.dart';
import '../features/profile/providers/notifications_provider.dart';
import '../features/promotions/providers/promotions_provider.dart';
import '../features/search/providers/search_provider.dart';
import '../features/services/providers/services_provider.dart';
import '../features/tours/providers/tours_provider.dart';
import '../features/transport/providers/transport_provider.dart';
import '../services/ai_service.dart';
import '../services/auth_service.dart';
import '../services/booking_service.dart';
import '../services/notification_service.dart';
import '../services/promotion_service.dart';
import '../services/provider_service.dart';
import '../services/public_service.dart';
import '../services/spot_service.dart';
import '../services/tour_service.dart';
import '../services/transport_service.dart';
import 'route_names.dart';
import 'routes.dart';
import 'theme.dart';

class KarnelTravelApp extends StatelessWidget {
  KarnelTravelApp({super.key, ApiClient? apiClient, LocalStorage? localStorage})
      : _apiClient = apiClient ?? ApiClient(),
        _localStorage = localStorage ?? LocalStorage();

  final ApiClient _apiClient;
  final LocalStorage _localStorage;

  @override
  Widget build(BuildContext context) {
    final authService = AuthService(_apiClient);
    final spotService = SpotService(_apiClient);
    final tourService = TourService(_apiClient);
    final providerService = ProviderService(_apiClient);
    final transportService = TransportService(_apiClient);
    final promotionService = PromotionService(_apiClient);
    final bookingService = BookingService(_apiClient);
    final notificationService = NotificationService(_apiClient);
    final publicService = PublicService(_apiClient);
    final aiService = AiService(_apiClient);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => LocaleProvider(_localStorage)..initialize(),
        ),
        ChangeNotifierProvider(
          create: (_) => AuthProvider(
            authService: authService,
            apiClient: _apiClient,
            localStorage: _localStorage,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => HomeProvider(
            spotService: spotService,
            tourService: tourService,
            aiService: aiService,
            localStorage: _localStorage,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => DestinationsProvider(
            spotService: spotService,
            aiService: aiService,
            localStorage: _localStorage,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => ToursProvider(
            tourService: tourService,
            spotService: spotService,
            aiService: aiService,
            localStorage: _localStorage,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => ServicesProvider(
            providerService: providerService,
            spotService: spotService,
            aiService: aiService,
            localStorage: _localStorage,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => TransportProvider(transportService),
        ),
        ChangeNotifierProvider(
          create: (_) => PromotionsProvider(
            promotionService,
            tourService: tourService,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => SearchProvider(
            spotService: spotService,
            tourService: tourService,
            providerService: providerService,
            aiService: aiService,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => BookingProvider(
            bookingService: bookingService,
            promotionService: promotionService,
            tourService: tourService,
            transportService: transportService,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => NotificationsProvider(notificationService),
        ),
        ChangeNotifierProvider(
          create: (_) => InfoProvider(publicService),
        ),
        ChangeNotifierProvider(
          create: (_) => AssistantProvider(
            aiService: aiService,
            localStorage: _localStorage,
          ),
        ),
      ],
      child: Builder(
        builder: (context) {
          final locale = context.watch<LocaleProvider>().locale;
          return MaterialApp(
            title: AppConstants.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            locale: locale,
            supportedLocales: const [
              Locale('en'),
              Locale('vi'),
            ],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            initialRoute: AppRoutes.main,
            onGenerateRoute: AppRouter.onGenerateRoute,
          );
        },
      ),
    );
  }
}
