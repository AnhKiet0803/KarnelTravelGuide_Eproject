import '../core/constants/api_constants.dart';
import '../core/network/api_client.dart';
import '../models/promotion.dart';

class PromotionService {
  const PromotionService(this._client);

  final ApiClient _client;

  Future<List<PromotionModel>> getPromotions() async {
    final data = await _client.get(ApiConstants.promotions);
    return ApiClient.extractList(data)
        .whereType<Map<String, dynamic>>()
        .map(PromotionModel.fromJson)
        .toList();
  }

  Future<PromoCheckResult> checkPromoCode({
    required String promoCode,
    required double orderAmount,
    String targetType = 'ALL',
    int? targetEntityId,
  }) async {
    final data = await _client.post(
      ApiConstants.checkPromotion,
      body: {
        'promoCode': promoCode.trim().toUpperCase(),
        'targetType': targetType,
        'targetEntityId': ?targetEntityId,
        'orderAmount': orderAmount,
      },
    );
    if (data is Map<String, dynamic>) {
      return PromoCheckResult.fromJson(data, orderAmount, promoCode.trim().toUpperCase());
    }
    throw const ApiException('Invalid promo code.');
  }
}
