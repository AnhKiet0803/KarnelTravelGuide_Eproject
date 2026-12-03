import '../core/constants/api_constants.dart';
import '../core/network/api_client.dart';
import '../models/feedback_item.dart';

class PublicService {
  const PublicService(this._client);

  final ApiClient _client;

  Future<void> sendContact({
    required String fullName,
    required String email,
    String? phone,
    String? subject,
    required String message,
  }) async {
    await _client.post(
      ApiConstants.contacts,
      body: {
        'fullName': fullName.trim(),
        'email': email.trim(),
        if (phone != null && phone.trim().isNotEmpty) 'phone': phone.trim(),
        if (subject != null && subject.trim().isNotEmpty) 'subject': subject.trim(),
        'message': message.trim(),
      },
    );
  }

  Future<void> sendFeedback({
    String targetType = 'GENERAL',
    int? targetId,
    required String fullName,
    required String email,
    required int rating,
    String? title,
    required String content,
  }) async {
    await _client.post(
      ApiConstants.feedbacks,
      body: {
        'targetType': targetType,
        'targetId': ?targetId,
        'fullName': fullName.trim(),
        'email': email.trim(),
        'rating': rating,
        if (title != null && title.trim().isNotEmpty) 'title': title.trim(),
        'content': content.trim(),
      },
    );
  }

  Future<List<FeedbackItem>> getApprovedFeedbacks({
    String? targetType,
    int? targetId,
  }) async {
    final data = await _client.get(
      ApiConstants.feedbacks,
      queryParameters: {
        if (targetType != null && targetType.isNotEmpty) 'targetType': targetType,
        'targetId': ?targetId,
      },
    );
    return ApiClient.extractList(data)
        .whereType<Map<String, dynamic>>()
        .map(FeedbackItem.fromJson)
        .toList();
  }
}
