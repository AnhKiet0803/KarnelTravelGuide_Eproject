import '../core/constants/api_constants.dart';
import '../core/network/api_client.dart';
import '../models/service_provider.dart';

class ProviderService {
  const ProviderService(this._client);

  final ApiClient _client;

  Future<List<ServiceProviderModel>> getProviders({
    String? serviceType,
    int? locationId,
    int? starRating,
    String? keyword,
    int pageSize = 500,
  }) async {
    final data = await _client.get(
      ApiConstants.serviceProviders,
      queryParameters: {
        'page': 1,
        'pageSize': pageSize,
        if (serviceType != null && serviceType.trim().isNotEmpty && serviceType != 'All')
          'serviceType': serviceType,
        if (locationId != null && locationId > 0) 'locationId': locationId,
        if (starRating != null && starRating > 0) 'starRating': starRating,
        if (keyword != null && keyword.trim().isNotEmpty) 'keyword': keyword.trim(),
      },
    );
    return ApiClient.extractList(data)
        .whereType<Map<String, dynamic>>()
        .map(ServiceProviderModel.fromJson)
        .where((p) => p.isActive)
        .toList();
  }

  Future<ServiceProviderModel> getProviderById(int id) async {
    final data = await _client.get('${ApiConstants.serviceProviders}/$id');
    if (data is Map<String, dynamic>) {
      return ServiceProviderModel.fromJson(data);
    }
    throw const ApiException('Service provider not found.');
  }

  Future<List<ServiceItemModel>> getAvailableRooms({
    required int providerId,
    required String checkIn,
    required String checkOut,
  }) async {
    final data = await _client.get(
      '${ApiConstants.serviceProviders}/$providerId/available-rooms',
      queryParameters: {
        'checkIn': checkIn,
        'checkOut': checkOut,
      },
    );
    return ApiClient.extractList(data)
        .whereType<Map<String, dynamic>>()
        .map(ServiceItemModel.fromJson)
        .toList();
  }
}
