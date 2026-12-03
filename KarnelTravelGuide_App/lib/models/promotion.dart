import '../core/constants/api_constants.dart';
import '../core/constants/app_constants.dart';
import '../core/utils/helpers.dart';

class PromotionModel {
  const PromotionModel({
    required this.promotionId,
    required this.title,
    this.promoCode = '',
    this.description = '',
    this.discountType = 'PERCENTAGE',
    this.discountValue = 0,
    this.minOrderAmount = 0,
    this.maxDiscountAmount,
    this.targetType = 'ALL',
    this.targetEntityId,
    this.locationName = '',
    this.startDate,
    this.endDate,
    this.maxUsageSlots,
    this.usedSlots = 0,
    this.remainingSlots,
    this.originalPrice,
    this.discountedPrice,
    this.thumbnailUrl = '',
    this.isActive = true,
  });

  final int promotionId;
  final String title;
  final String promoCode;
  final String description;
  final String discountType;
  final double discountValue;
  final double minOrderAmount;
  final double? maxDiscountAmount;
  final String targetType;
  final int? targetEntityId;
  final String locationName;
  final DateTime? startDate;
  final DateTime? endDate;
  final int? maxUsageSlots;
  final int usedSlots;
  final int? remainingSlots;
  final double? originalPrice;
  final double? discountedPrice;
  final String thumbnailUrl;
  final bool isActive;

  bool get isPercentage =>
      discountType.toUpperCase().contains('PERCENT') || discountType == '%';

  String get discountBadge {
    if (isPercentage) {
      return '-${discountValue.toStringAsFixed(0)}%';
    }
    return 'Save ${AppHelpers.formatPrice(discountValue)}';
  }

  String get liveStatus {
    final now = DateTime.now();
    if (!isActive) return 'Expired';
    if (remainingSlots != null && remainingSlots! <= 0) return 'Sold Out';
    if (startDate != null && now.isBefore(startDate!)) return 'Coming soon';
    if (endDate != null && now.isAfter(endDate!)) return 'Expired';
    return 'Active';
  }

  String get resolvedThumbnail => ApiConstants.resolveImageUrl(
        thumbnailUrl,
        fallback: AppConstants.fallbackTourImage,
      );

  PromotionModel copyWith({
    String? locationName,
    double? originalPrice,
    double? discountedPrice,
    String? thumbnailUrl,
  }) {
    return PromotionModel(
      promotionId: promotionId,
      title: title,
      promoCode: promoCode,
      description: description,
      discountType: discountType,
      discountValue: discountValue,
      minOrderAmount: minOrderAmount,
      maxDiscountAmount: maxDiscountAmount,
      targetType: targetType,
      targetEntityId: targetEntityId,
      locationName: locationName ?? this.locationName,
      startDate: startDate,
      endDate: endDate,
      maxUsageSlots: maxUsageSlots,
      usedSlots: usedSlots,
      remainingSlots: remainingSlots,
      originalPrice: originalPrice ?? this.originalPrice,
      discountedPrice: discountedPrice ?? this.discountedPrice,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      isActive: isActive,
    );
  }

  factory PromotionModel.fromJson(Map<String, dynamic> json) {
    final rawTargets = json['targets'];
    String resolvedTargetType = (json['targetType'] ?? 'ALL').toString();
    int? resolvedTargetEntityId = json['targetEntityId'] != null
        ? AppHelpers.toInt(json['targetEntityId'])
        : null;

    if (rawTargets is List && rawTargets.isNotEmpty) {
      final first = rawTargets.whereType<Map<String, dynamic>>().firstOrNull;
      if (first != null) {
        resolvedTargetType = (first['targetType'] ?? resolvedTargetType).toString();
        if (first['targetEntityId'] != null) {
          resolvedTargetEntityId = AppHelpers.toInt(first['targetEntityId']);
        }
      }
    }

    final maxSlots = json['maxUsageSlots'] != null ? AppHelpers.toInt(json['maxUsageSlots']) : null;
    final used = AppHelpers.toInt(json['usedSlots']);
    final remaining = json['remainingSlots'] != null
        ? AppHelpers.toInt(json['remainingSlots'])
        : (maxSlots != null ? (maxSlots - used).clamp(0, maxSlots) : null);

    return PromotionModel(
      promotionId: AppHelpers.toInt(json['promotionId'] ?? json['id']),
      title: (json['title'] ?? json['promotionName'] ?? json['name'] ?? '').toString(),
      promoCode: (json['promoCode'] ?? json['code'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      discountType: (json['discountType'] ?? 'PERCENTAGE').toString(),
      discountValue: AppHelpers.toDouble(json['discountValue'] ?? json['discountPercent'] ?? json['discountAmount']),
      minOrderAmount: AppHelpers.toDouble(json['minOrderAmount']),
      maxDiscountAmount: json['maxDiscountAmount'] != null ? AppHelpers.toDouble(json['maxDiscountAmount']) : null,
      targetType: resolvedTargetType.toUpperCase(),
      targetEntityId: resolvedTargetEntityId,
      locationName: (json['locationName'] ?? '').toString(),
      startDate: AppHelpers.tryParseDate(json['startDate']),
      endDate: AppHelpers.tryParseDate(json['endDate']),
      maxUsageSlots: maxSlots,
      usedSlots: used,
      remainingSlots: remaining,
      originalPrice: json['originalPrice'] != null ? AppHelpers.toDouble(json['originalPrice']) : null,
      discountedPrice: json['discountedPrice'] != null ? AppHelpers.toDouble(json['discountedPrice']) : null,
      thumbnailUrl: (json['thumbnailUrl'] ?? json['imageUrl'] ?? json['bannerUrl'] ?? '').toString(),
      isActive: AppHelpers.toBool(json['isActive'], true),
    );
  }
}

class PromoCheckResult {
  const PromoCheckResult({
    required this.isValid,
    this.discountAmount = 0,
    this.finalAmount = 0,
    this.message = '',
    this.promoCode = '',
  });

  final bool isValid;
  final double discountAmount;
  final double finalAmount;
  final String message;
  final String promoCode;

  factory PromoCheckResult.fromJson(Map<String, dynamic> json, double orderAmount, String code) {
    final discount = AppHelpers.toDouble(json['discountAmount'] ?? json['discount']);
    final finalAmt = json['finalAmount'] != null
        ? AppHelpers.toDouble(json['finalAmount'])
        : (orderAmount - discount).clamp(0.0, double.infinity);

    return PromoCheckResult(
      isValid: AppHelpers.toBool(json['isValid'], true),
      discountAmount: discount,
      finalAmount: finalAmt,
      message: (json['message'] ?? 'Promo code applied successfully!').toString(),
      promoCode: (json['promoCode'] ?? code).toString(),
    );
  }
}
