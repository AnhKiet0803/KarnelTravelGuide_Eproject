import '../core/utils/helpers.dart';

class FeedbackItem {
  const FeedbackItem({
    required this.feedbackId,
    required this.fullName,
    this.email = '',
    this.targetType = 'GENERAL',
    this.targetId,
    this.rating = 5,
    this.title = '',
    this.content = '',
    this.createdAt,
  });

  final int feedbackId;
  final String fullName;
  final String email;
  final String targetType;
  final int? targetId;
  final int rating;
  final String title;
  final String content;
  final DateTime? createdAt;

  factory FeedbackItem.fromJson(Map<String, dynamic> json) {
    return FeedbackItem(
      feedbackId: AppHelpers.toInt(json['feedbackId'] ?? json['id']),
      fullName: (json['fullName'] ?? json['customerName'] ?? 'Traveler').toString(),
      email: (json['email'] ?? '').toString(),
      targetType: (json['targetType'] ?? 'GENERAL').toString(),
      targetId: json['targetId'] != null ? AppHelpers.toInt(json['targetId']) : null,
      rating: AppHelpers.toInt(json['rating'], 5),
      title: (json['title'] ?? '').toString(),
      content: (json['content'] ?? json['comment'] ?? json['message'] ?? '').toString(),
      createdAt: AppHelpers.tryParseDate(json['createdAt']),
    );
  }
}
