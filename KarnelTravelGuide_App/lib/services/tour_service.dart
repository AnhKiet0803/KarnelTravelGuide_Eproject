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
        .where((t) => t.isActive && (t.departures.isEmpty || t.hasUpcomingDepartures))
        .toList();
  }

  Future<TourModel> getTourById(int id) async {
    final data = await _client.get('${ApiConstants.tours}/$id');
    if (data is Map<String, dynamic>) {
      return TourModel.fromJson(data);
    }
    throw const ApiException('Tour not found.');
  }

  /// Resolves full tour details (including day-by-day itinerary) for a booking detail item.
  /// Works even when the booking payload only includes departureId or tourName.
  Future<TourModel?> findTourForBooking({
    int? tourId,
    int? departureId,
    String? tourName,
  }) async {
    if (tourId != null && tourId > 0) {
      return getTourById(tourId);
    }
    final data = await _client.get(
      ApiConstants.tours,
      queryParameters: {
        'pageSize': 500,
        'includePast': true,
      },
    );
    final allTours = ApiClient.extractList(data)
        .whereType<Map<String, dynamic>>()
        .map(TourModel.fromJson)
        .toList();

    TourModel? matched;
    if (departureId != null && departureId > 0) {
      matched = allTours.where((t) => t.departures.any((d) => d.departureId == departureId)).firstOrNull;
    }
    if (matched == null && tourName != null && tourName.trim().isNotEmpty) {
      final needle = tourName.trim().toLowerCase();
      matched = allTours.where((t) => t.tourName.trim().toLowerCase() == needle).firstOrNull ??
          allTours.where((t) => t.tourName.toLowerCase().contains(needle)).firstOrNull;
    }
    if (matched == null) return null;
    return getTourById(matched.tourId);
  }
}
