import '../core/constants/api_constants.dart';
import '../core/network/api_client.dart';
import '../models/booking.dart';

class BookingService {
  const BookingService(this._client);

  final ApiClient _client;

  Future<BookingModel> createBooking(Map<String, dynamic> payload) async {
    final data = await _client.post(ApiConstants.bookings, body: payload);
    if (data is Map<String, dynamic>) {
      return BookingModel.fromJson(data);
    }
    throw const ApiException('Could not create booking.');
  }

  Future<List<BookingModel>> getMyBookings({int pageSize = 200}) async {
    final data = await _client.get(
      ApiConstants.myBookings,
      queryParameters: {
        'pageSize': pageSize,
        'sortDirection': 'desc',
      },
    );
    return ApiClient.extractList(data)
        .whereType<Map<String, dynamic>>()
        .map(BookingModel.fromJson)
        .toList();
  }

  Future<BookingModel> getBookingByCode(String codeOrId) async {
    final data = await _client.get('${ApiConstants.bookings}/${codeOrId.trim()}');
    if (data is Map<String, dynamic>) {
      return BookingModel.fromJson(data);
    }
    throw const ApiException('Booking not found.');
  }

  Future<void> cancelBooking(String bookingCode, {required String reason}) async {
    await _client.post(
      '${ApiConstants.bookings}/$bookingCode/cancel',
      body: {'reason': reason.trim()},
    );
  }

  Future<PayPalOrderResponse> createPayPalOrder(String bookingCode) async {
    final data = await _client.post(
      ApiConstants.paypalCreateOrder,
      body: {'bookingCode': bookingCode},
    );
    if (data is Map<String, dynamic>) {
      return PayPalOrderResponse.fromJson(data);
    }
    throw const ApiException('Could not initialize PayPal checkout.');
  }

  Future<void> capturePayPalOrder({
    required String paypalOrderId,
    required String bookingCode,
  }) async {
    await _client.post(
      '${ApiConstants.paypalCaptureOrder}/$paypalOrderId',
      body: {'bookingCode': bookingCode},
    );
  }
}
