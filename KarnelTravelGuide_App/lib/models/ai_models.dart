import '../core/constants/api_constants.dart';
import '../core/constants/app_constants.dart';
import '../core/utils/helpers.dart';

class AiRecommendationItem {
  const AiRecommendationItem({
    required this.key,
    required this.itemType,
    required this.itemId,
    required this.name,
    this.reason = '',
    this.locationName = '',
    this.categoryLabel = '',
    this.imageUrl = '',
    this.actionUrl = '',
    this.price,
  });

  final String key;
  final String itemType; // TOUR, SPOT, SERVICE
  final int itemId;
  final String name;
  final String reason;
  final String locationName;
  final String categoryLabel;
  final String imageUrl;
  final String actionUrl;
  final double? price;

  String get resolvedImage => ApiConstants.resolveImageUrl(
        imageUrl,
        fallback: itemType.toUpperCase() == 'TOUR'
            ? AppConstants.fallbackTourImage
            : itemType.toUpperCase() == 'SERVICE'
                ? AppConstants.fallbackHotelImage
                : AppConstants.fallbackDestinationImage,
      );

  factory AiRecommendationItem.fromJson(Map<String, dynamic> json) {
    return AiRecommendationItem(
      key: (json['key'] ?? '${json['itemType']}_${json['itemId']}').toString(),
      itemType: (json['itemType'] ?? 'SPOT').toString(),
      itemId: AppHelpers.toInt(json['itemId'] ?? json['id']),
      name: (json['name'] ?? json['title'] ?? '').toString(),
      reason: (json['reason'] ?? '').toString(),
      locationName: (json['locationName'] ?? '').toString(),
      categoryLabel: (json['categoryLabel'] ?? json['itemType'] ?? '').toString(),
      imageUrl: (json['imageUrl'] ?? json['thumbnailUrl'] ?? '').toString(),
      actionUrl: (json['actionUrl'] ?? '').toString(),
      price: json['price'] != null ? AppHelpers.toDouble(json['price']) : null,
    );
  }
}

class AiSmartSearchResponse {
  const AiSmartSearchResponse({
    this.summaryLabel = '',
    this.category = '',
    this.maxBudget,
    this.minStars,
    this.items = const [],
  });

  final String summaryLabel;
  final String category;
  final double? maxBudget;
  final int? minStars;
  final List<AiRecommendationItem> items;

  factory AiSmartSearchResponse.fromJson(Map<String, dynamic> json) {
    final filter = json['filter'] is Map<String, dynamic>
        ? json['filter'] as Map<String, dynamic>
        : <String, dynamic>{};

    return AiSmartSearchResponse(
      summaryLabel: (filter['summaryLabel'] ?? json['summaryLabel'] ?? '').toString(),
      category: (filter['category'] ?? filter['serviceType'] ?? '').toString(),
      maxBudget: filter['maxPrice'] != null ? AppHelpers.toDouble(filter['maxPrice']) : null,
      minStars: filter['minStars'] != null ? AppHelpers.toInt(filter['minStars']) : null,
      items: (json['items'] as List? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(AiRecommendationItem.fromJson)
          .toList(),
    );
  }
}

class AssistantMessage {
  const AssistantMessage({
    required this.isUser,
    required this.text,
    this.steps = const [],
    this.isError = false,
  });

  final bool isUser;
  final String text;
  final List<String> steps;
  final bool isError;
}
