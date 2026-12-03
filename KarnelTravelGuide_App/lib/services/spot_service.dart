import '../core/constants/api_constants.dart';
import '../core/network/api_client.dart';
import '../models/location.dart';
import '../models/tourist_spot.dart';

class SpotService {
  const SpotService(this._client);

  final ApiClient _client;

  Future<List<TouristSpot>> getSpots({
    String? keyword,
    int? locationId,
    int? categoryId,
    int pageSize = 500,
  }) async {
    final data = await _client.get(
      ApiConstants.touristSpots,
      queryParameters: {
        'pageSize': pageSize,
        if (keyword != null && keyword.trim().isNotEmpty) 'keyword': keyword.trim(),
        if (locationId != null && locationId > 0) 'locationId': locationId,
        if (categoryId != null && categoryId > 0) 'categoryId': categoryId,
      },
    );
    return ApiClient.extractList(data)
        .whereType<Map<String, dynamic>>()
        .map(TouristSpot.fromJson)
        .toList();
  }

  Future<List<TouristSpot>> getFeaturedSpots() async {
    final data = await _client.get(ApiConstants.featuredSpots);
    return ApiClient.extractList(data)
        .whereType<Map<String, dynamic>>()
        .map(TouristSpot.fromJson)
        .toList();
  }

  Future<TouristSpot> getSpotById(int id) async {
    final data = await _client.get('${ApiConstants.touristSpots}/$id');
    if (data is Map<String, dynamic>) {
      return TouristSpot.fromJson(data);
    }
    throw const ApiException('Destination not found.');
  }

  Future<List<LocationModel>> getLocations() async {
    final data = await _client.get(ApiConstants.locations);
    return ApiClient.extractList(data)
        .whereType<Map<String, dynamic>>()
        .map(LocationModel.fromJson)
        .toList();
  }

  Future<List<CategoryTypeModel>> getCategories() async {
    final data = await _client.get(ApiConstants.categoryTypes);
    return ApiClient.extractList(data)
        .whereType<Map<String, dynamic>>()
        .map(CategoryTypeModel.fromJson)
        .toList();
  }
}
