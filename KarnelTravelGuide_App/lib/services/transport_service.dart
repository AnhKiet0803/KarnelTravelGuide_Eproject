import '../core/constants/api_constants.dart';
import '../core/network/api_client.dart';
import '../models/transport.dart';

class TransportService {
  const TransportService(this._client);

  final ApiClient _client;

  Future<List<TransportSchedule>> getSchedules({
    int pageSize = 1000,
  }) async {
    final data = await _client.get(
      ApiConstants.transportSchedules,
      queryParameters: {'pageSize': pageSize},
    );
    return ApiClient.extractList(data)
        .whereType<Map<String, dynamic>>()
        .map(TransportSchedule.fromJson)
        .where((s) => s.isUpcoming)
        .toList();
  }

  Future<TransportSchedule> getScheduleById(int id) async {
    final data = await _client.get('${ApiConstants.transportSchedules}/$id');
    if (data is Map<String, dynamic>) {
      return TransportSchedule.fromJson(data);
    }
    throw const ApiException('Schedule not found.');
  }
}
