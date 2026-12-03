import '../core/utils/helpers.dart';

class NotificationItem {
  const NotificationItem({
    required this.notificationId,
    required this.title,
    required this.message,
    this.notificationType = 'SYSTEM',
    this.isRead = false,
    this.referenceId,
    this.createdAt,
  });

  final int notificationId;
  final String title;
  final String message;
  final String notificationType;
  final bool isRead;
  final String? referenceId;
  final DateTime? createdAt;

  NotificationItem copyWith({bool? isRead}) {
    return NotificationItem(
      notificationId: notificationId,
      title: title,
      message: message,
      notificationType: notificationType,
      isRead: isRead ?? this.isRead,
      referenceId: referenceId,
      createdAt: createdAt,
    );
  }

  factory NotificationItem.fromJson(Map<String, dynamic> json) {
    return NotificationItem(
      notificationId: AppHelpers.toInt(json['notificationId'] ?? json['id']),
      title: (json['title'] ?? 'Notification').toString(),
      message: (json['message'] ?? json['content'] ?? '').toString(),
      notificationType: (json['notificationType'] ?? json['type'] ?? 'SYSTEM').toString(),
      isRead: AppHelpers.toBool(json['isRead']),
      referenceId: json['referenceId']?.toString(),
      createdAt: AppHelpers.tryParseDate(json['createdAt'] ?? json['sentAt']),
    );
  }
}
