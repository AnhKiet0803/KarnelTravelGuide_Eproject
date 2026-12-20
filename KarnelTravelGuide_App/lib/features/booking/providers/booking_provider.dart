import 'package:flutter/foundation.dart';
import '../../../models/booking.dart';
import '../../../models/promotion.dart';
import '../../../models/tour.dart';
import '../../../models/transport.dart';
import '../../../services/booking_service.dart';
import '../../../services/promotion_service.dart';
import '../../../services/tour_service.dart';
import '../../../services/transport_service.dart';

class BookingProvider extends ChangeNotifier {
  BookingProvider({
    required this._bookingService,
    required this._promotionService,
    this._tourService,
    this._transportService,
  });

  final BookingService _bookingService;
  final PromotionService _promotionService;
  final TourService? _tourService;
  final TransportService? _transportService;

  List<BookingModel> _myBookings = const [];
  bool _isLoadingList = false;
  bool _isSubmitting = false;
  String? _error;
  String _statusFilter = 'ALL';

  List<BookingModel> get myBookings => _myBookings;
  bool get isLoadingList => _isLoadingList;
  bool get isSubmitting => _isSubmitting;
  String? get error => _error;
  String get statusFilter => _statusFilter;

  List<BookingModel> get filteredBookings {
    switch (_statusFilter) {
      case 'CONFIRMED':
        return _myBookings.where((b) => b.isConfirmed).toList();
      case 'PENDING':
        return _myBookings.where((b) => b.isPending).toList();
      case 'CANCELLED':
        return _myBookings.where((b) => b.isCancelled).toList();
      default:
        return _myBookings;
    }
  }

  int get confirmedCount => _myBookings.where((b) => b.isConfirmed).length;
  int get pendingCount => _myBookings.where((b) => b.isPending).length;
  double get confirmedSpend => _myBookings
      .where((b) => b.isConfirmed || b.isPaid)
      .fold(0.0, (sum, b) => sum + b.totalAmount);

  void setStatusFilter(String value) {
    _statusFilter = value;
    notifyListeners();
  }

  Future<void> loadMyBookings() async {
    _isLoadingList = true;
    _error = null;
    notifyListeners();

    try {
      _myBookings = await _bookingService.getMyBookings();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoadingList = false;
      notifyListeners();
    }
  }

  Future<BookingModel?> createBooking(Map<String, dynamic> payload) async {
    _isSubmitting = true;
    _error = null;
    notifyListeners();

    try {
      final created = await _bookingService.createBooking(payload);
      // Prepend & refresh list so the Bookings tab is immediately up to date.
      _myBookings = [created, ..._myBookings];
      return created;
    } catch (e) {
      _error = e.toString();
      return null;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  Future<PromoCheckResult?> validatePromo({
    required String promoCode,
    required double orderAmount,
    String targetType = 'ALL',
    int? targetEntityId,
  }) async {
    try {
      return await _promotionService.checkPromoCode(
        promoCode: promoCode,
        orderAmount: orderAmount,
        targetType: targetType,
        targetEntityId: targetEntityId,
      );
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return null;
    }
  }

  Future<BookingModel> getBookingByCode(String code) {
    return _bookingService.getBookingByCode(code);
  }

  Future<TourModel?> resolveTourForDetail(BookingDetailItem detail) async {
    if (_tourService == null) return null;
    try {
      return await _tourService.findTourForBooking(
        tourId: detail.tourId,
        departureId: detail.departureId,
        tourName: detail.itemName,
      );
    } catch (_) {
      return null;
    }
  }

  Future<TransportSchedule?> resolveScheduleForDetail(BookingDetailItem detail) async {
    if (_transportService == null || detail.scheduleId == null || detail.scheduleId! <= 0) {
      return null;
    }
    try {
      return await _transportService.getScheduleById(detail.scheduleId!);
    } catch (_) {
      return null;
    }
  }

  Future<bool> cancelBooking(String bookingCode, String reason) async {
    _isSubmitting = true;
    _error = null;
    notifyListeners();

    try {
      await _bookingService.cancelBooking(bookingCode, reason: reason);
      await loadMyBookings();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  Future<PayPalOrderResponse?> createPayPalOrder(String bookingCode) async {
    _isSubmitting = true;
    _error = null;
    notifyListeners();

    try {
      return await _bookingService.createPayPalOrder(bookingCode);
    } catch (e) {
      _error = e.toString();
      return null;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  Future<bool> capturePayPalOrder({
    required String paypalOrderId,
    required String bookingCode,
  }) async {
    _isSubmitting = true;
    _error = null;
    notifyListeners();

    try {
      await _bookingService.capturePayPalOrder(
        paypalOrderId: paypalOrderId,
        bookingCode: bookingCode,
      );
      await loadMyBookings();
      return true;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }
}
