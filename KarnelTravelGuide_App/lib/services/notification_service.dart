import '../core/constants/api_constants.dart';
import '../core/network/api_client.dart';
import '../core/utils/helpers.dart';
import '../models/notification_item.dart';

class NotificationService {
  const NotificationService(this._client);

  final ApiClient _client;

  Future<List<NotificationItem>> getNotifications({bool? unreadOnly}) async {
    final data = await _client.get(
      ApiConstants.notifications,
      queryParameters: {
        'unreadOnly': ?unreadOnly,
      },
    );
    return ApiClient.extractList(data)
        .whereType<Map<String, dynamic>>()
        .map(NotificationItem.fromJson)
        .toList();
  }

  Future<int> getUnreadCount() async {
    final data = await _client.get(ApiConstants.unreadNotificationCount);
    if (data is num) return data.toInt();
    if (data is Map<String, dynamic>) {
      return AppHelpers.toInt(data['unreadCount'] ?? data['count']);
    }
    return 0;
  }

  Future<void> markAsRead(int id) async {
    await _client.put('${ApiConstants.notifications}/$id/read');
  }

  Future<void> markAllAsRead() async {
    await _client.put(ApiConstants.markAllNotificationsRead);
  }
}
