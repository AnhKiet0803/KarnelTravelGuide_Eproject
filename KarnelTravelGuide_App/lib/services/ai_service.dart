import '../core/constants/api_constants.dart';
import '../core/network/api_client.dart';
import '../models/ai_models.dart';

class AiService {
  const AiService(this._client);

  final ApiClient _client;

  Future<List<AiRecommendationItem>> getRecommendations({
    List<Map<String, dynamic>> recentlyViewed = const [],
    int count = 6,
  }) async {
    final data = await _client.post(
      ApiConstants.recommendations,
      body: {
        'recentlyViewed': recentlyViewed,
        'count': count,
      },
    );
    if (data is Map<String, dynamic> && data['items'] is List) {
      return (data['items'] as List)
          .whereType<Map<String, dynamic>>()
          .map(AiRecommendationItem.fromJson)
          .toList();
    }
    return ApiClient.extractList(data)
        .whereType<Map<String, dynamic>>()
        .map(AiRecommendationItem.fromJson)
        .toList();
  }

  Future<void> trackExperienceView(String itemType, int itemId) async {
    try {
      await _client.post(
        ApiConstants.recommendationsView,
        body: {'itemType': itemType, 'itemId': itemId},
      );
    } catch (_) {}
  }

  Future<AiSmartSearchResponse> smartSearch(String query) async {
    final data = await _client.post(
      ApiConstants.recommendationsSearch,
      body: {'query': query.trim()},
    );
    if (data is Map<String, dynamic>) {
      return AiSmartSearchResponse.fromJson(data);
    }
    return const AiSmartSearchResponse();
  }

  Future<AssistantMessage> askAssistant(String message) async {
    final data = await _client.post(
      ApiConstants.assistantAsk,
      body: {'message': message.trim()},
    );
    if (data is Map<String, dynamic>) {
      final rawSteps = data['steps'];
      final steps = rawSteps is List
          ? rawSteps
              .map(_formatStepLabel)
              .where((e) => e.trim().isNotEmpty)
              .toSet()
              .toList()
          : <String>[];
      return AssistantMessage(
        isUser: false,
        text: (data['answer'] ?? data['message'] ?? 'I could not generate an answer right now.').toString(),
        steps: steps,
        isError: data['isError'] == true,
      );
    }
    return const AssistantMessage(
      isUser: false,
      text: 'I could not generate an answer right now.',
      isError: true,
    );
  }

  static String _formatStepLabel(dynamic raw) {
    String name = '';
    if (raw is Map) {
      name = (raw['function'] ?? raw['name'] ?? '').toString().trim();
    } else {
      name = raw.toString().trim();
    }
    const labels = {
      'searchTours': 'Search Tours',
      'searchStaysAndDining': 'Stays & Dining',
      'searchTransportSchedules': 'Transport Schedules',
      'searchTouristSpots': 'Tourist Spots',
      'getActivePromotions': 'Active Promotions',
      'getMyBookings': 'My Bookings',
      'lookupBookingByCode': 'Booking Lookup',
    };
    return labels[name] ?? name;
  }
}
