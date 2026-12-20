import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kaneltravelguide_app/app/app.dart';
import 'package:kaneltravelguide_app/core/network/api_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

ApiClient createMockApiClient() {
  final mock = MockClient((request) async {
    return http.Response(
      jsonEncode([]),
      200,
      headers: {'content-type': 'application/json'},
    );
  });
  return ApiClient(baseUrl: 'http://test/api', httpClient: mock);
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('KarnelTravelApp renders Home shell and bottom navigation', (tester) async {
    await tester.pumpWidget(KarnelTravelApp(apiClient: createMockApiClient()));
    await tester.pumpAndSettle();

    expect(find.text('Karnel Travels'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Search'), findsOneWidget);
    expect(find.text('Bookings'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
    expect(find.byTooltip('Ask AI'), findsOneWidget);
  });

  testWidgets('Switching to Profile tab shows Sign In and Info links', (tester) async {
    await tester.pumpWidget(KarnelTravelApp(apiClient: createMockApiClient()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    expect(find.text('Sign in to Karnel Travels'), findsOneWidget);
    expect(find.text('My Bookings & E-Vouchers'), findsOneWidget);
  });
}
