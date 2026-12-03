import '../core/constants/api_constants.dart';
import '../core/network/api_client.dart';
import '../models/tour.dart';

class TourService {
  const TourService(this._client);

  final ApiClient _client;

  Future<List<TourModel>> getTours({
    String? keyword,
    int? destinationLocationId,
    int pageSize = 500,
  }) async {
    final data = await _client.get(
      ApiConstants.tours,
      queryParameters: {
        'pageSize': pageSize,
        if (keyword != null && keyword.trim().isNotEmpty) 'keyword': keyword.trim(),
        if (destinationLocationId != null && destinationLocationId > 0)
          'destinationLocationId': destinationLocationId,
      },
    );
    return ApiClient.extractList(data)
        .whereType<Map<String, dynamic>>()
        .map(TourModel.fromJson)
        .where((t) => t.isActive)
        .toList();
  }

  Future<TourModel> getTourById(int id) async {
    final data = await _client.get('${ApiConstants.tours}/$id');
    if (data is Map<String, dynamic>) {
      return TourModel.fromJson(data);
    }
    throw const ApiException('Tour not found.');
  }
}
