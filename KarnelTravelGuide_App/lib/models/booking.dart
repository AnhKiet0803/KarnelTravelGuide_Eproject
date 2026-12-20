import '../core/utils/helpers.dart';

class BookingDetailItem {
  const BookingDetailItem({
    this.detailId = 0,
    this.serviceCategory = '',
    this.itemName = '',
    this.quantity = 1,
    this.unitPrice = 0,
    this.subtotal = 0,
    this.checkInDate,
    this.checkOutDate,
    this.departureId,
    this.tourId,
    this.departureDate,
    this.returnDate,
    this.scheduleId,
    this.serviceItemId,
    this.providerId,
    this.providerName = '',
  });

  final int detailId;
  final String serviceCategory;
  final String itemName;
  final int quantity;
  final double unitPrice;
  final double subtotal;
  final DateTime? checkInDate;
  final DateTime? checkOutDate;
  final int? departureId;
  final int? tourId;
  final DateTime? departureDate;
  final DateTime? returnDate;
  final int? scheduleId;
  final int? serviceItemId;
  final int? providerId;
  final String providerName;

  factory BookingDetailItem.fromJson(Map<String, dynamic> json) {
    final qty = AppHelpers.toInt(json['quantity'], 1);
    final unit = AppHelpers.toDouble(json['unitPrice'] ?? json['price']);
    final sub = json['subtotal'] != null
        ? AppHelpers.toDouble(json['subtotal'])
        : (json['lineTotal'] != null
            ? AppHelpers.toDouble(json['lineTotal'])
            : (json['totalPrice'] != null ? AppHelpers.toDouble(json['totalPrice']) : unit * qty));

    return BookingDetailItem(
      detailId: AppHelpers.toInt(json['bookingDetailId'] ?? json['detailId'] ?? json['id']),
      serviceCategory: (json['serviceCategory'] ?? '').toString(),
      itemName: (json['itemName'] ??
              json['serviceName'] ??
              json['tourName'] ??
              json['routeName'] ??
              json['description'] ??
              'Travel Service')
          .toString(),
      quantity: qty,
      unitPrice: unit,
      subtotal: sub,
      checkInDate: AppHelpers.tryParseDate(json['checkInDate']),
      checkOutDate: AppHelpers.tryParseDate(json['checkOutDate']),
      departureId: json['departureId'] != null ? AppHelpers.toInt(json['departureId']) : null,
      tourId: json['tourId'] != null ? AppHelpers.toInt(json['tourId']) : null,
      departureDate: AppHelpers.tryParseDate(json['departureDate']),
      returnDate: AppHelpers.tryParseDate(json['returnDate']),
      scheduleId: json['scheduleId'] != null ? AppHelpers.toInt(json['scheduleId']) : null,
      serviceItemId: json['serviceItemId'] != null ? AppHelpers.toInt(json['serviceItemId']) : null,
      providerId: json['providerId'] != null ? AppHelpers.toInt(json['providerId']) : null,
      providerName: (json['providerName'] ?? '').toString(),
    );
  }
}

class BookingModel {
  const BookingModel({
    required this.bookingCode,
    this.bookingId = 0,
    this.customerName = '',
    this.customerPhone = '',
    this.customerEmail = '',
    this.bookingType = 'TOUR',
    this.bookingStatus = 'PENDING',
    this.paymentStatus = 'UNPAID',
    this.paymentMethod = 'PAYPAL',
    this.serviceStartDate,
    this.createdAt,
    this.totalAmount = 0,
    this.discountAmount = 0,
    this.promoCode = '',
    this.notes = '',
    this.holdExpiresAt,
    this.holdSecondsRemaining = 300,
    this.details = const [],
  });

  final String bookingCode;
  final int bookingId;
  final String customerName;
  final String customerPhone;
  final String customerEmail;
  final String bookingType;
  final String bookingStatus;
  final String paymentStatus;
  final String paymentMethod;
  final DateTime? serviceStartDate;
  final DateTime? createdAt;
  final double totalAmount;
  final double discountAmount;
  final String promoCode;
  final String notes;
  final DateTime? holdExpiresAt;
  final int holdSecondsRemaining;
  final List<BookingDetailItem> details;

  bool get isPending =>
      bookingStatus.toUpperCase().contains('PENDING') ||
      bookingStatus.toUpperCase().contains('HOLD');

  bool get isConfirmed =>
      bookingStatus.toUpperCase().contains('CONFIRMED') ||
      bookingStatus.toUpperCase().contains('COMPLETED');

  bool get isCancelled =>
      bookingStatus.toUpperCase().contains('CANCEL') ||
      bookingStatus.toUpperCase().contains('EXPIRED');

  bool get isPaid => paymentStatus.toUpperCase() == 'PAID';

  bool get isPayPal => paymentMethod.toUpperCase() == 'PAYPAL';

  bool get canContinuePayPalPayment =>
      isPayPal && !isPaid && !isCancelled && isPending;

  bool get hasIssuedVoucher =>
      isPaid || (isConfirmed && !isPending && !isCancelled);

  int get effectiveHoldSecondsRemaining {
    if (holdExpiresAt != null) {
      final diff = holdExpiresAt!.difference(DateTime.now()).inSeconds;
      return diff > 0 ? diff : 0;
    }
    return holdSecondsRemaining > 0 ? holdSecondsRemaining : 0;
  }

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    final holdExpires = AppHelpers.tryParseDate(json['holdExpiresAt']);
    final rawHoldSeconds = json['holdSecondsRemaining'] != null
        ? AppHelpers.toDouble(json['holdSecondsRemaining']).round()
        : (holdExpires != null
            ? holdExpires.difference(DateTime.now()).inSeconds.clamp(0, 86400)
            : 300);

    return BookingModel(
      bookingCode: (json['bookingCode'] ?? json['code'] ?? '').toString(),
      bookingId: AppHelpers.toInt(json['bookingId'] ?? json['id']),
      customerName: (json['customerName'] ?? '').toString(),
      customerPhone: (json['customerPhone'] ?? '').toString(),
      customerEmail: (json['customerEmail'] ?? '').toString(),
      bookingType: (json['bookingType'] ?? 'TOUR').toString(),
      bookingStatus: (json['bookingStatus'] ?? json['status'] ?? 'PENDING').toString(),
      paymentStatus: (json['paymentStatus'] ?? 'UNPAID').toString(),
      paymentMethod: (json['paymentMethod'] ?? 'PAYPAL').toString(),
      serviceStartDate: AppHelpers.tryParseDate(json['serviceStartDate']),
      createdAt: AppHelpers.tryParseDate(json['createdAt'] ?? json['bookingDate']),
      totalAmount: AppHelpers.toDouble(json['totalAmount'] ?? json['finalAmount']),
      discountAmount: AppHelpers.toDouble(json['discountAmount']),
      promoCode: (json['promoCode'] ?? '').toString(),
      notes: (json['notes'] ?? '').toString(),
      holdExpiresAt: holdExpires,
      holdSecondsRemaining: rawHoldSeconds,
      details: ((json['details'] ?? json['bookingDetails']) as List? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(BookingDetailItem.fromJson)
          .toList(),
    );
  }
}

class PayPalOrderResponse {
  const PayPalOrderResponse({
    required this.paypalOrderId,
    required this.approvalUrl,
  });

  final String paypalOrderId;
  final String approvalUrl;

  factory PayPalOrderResponse.fromJson(Map<String, dynamic> json) {
    return PayPalOrderResponse(
      paypalOrderId: (json['paypalOrderId'] ?? json['orderId'] ?? json['id'] ?? '').toString(),
      approvalUrl: (json['approvalUrl'] ?? json['approveUrl'] ?? '').toString(),
    );
  }
}
