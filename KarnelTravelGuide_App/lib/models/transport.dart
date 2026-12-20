import '../core/constants/api_constants.dart';
import '../core/constants/app_constants.dart';
import '../core/utils/helpers.dart';

class TransportSchedule {
  const TransportSchedule({
    required this.scheduleId,
    this.routeId = 0,
    this.vehicleId = 0,
    this.departureLocationName = '',
    this.destinationLocationName = '',
    this.vehicleName = '',
    this.vehicleType = 'Limousine',
    this.operatorName = '',
    this.departureDate,
    this.departureTime = '',
    this.arrivalTime = '',
    this.durationLabel = '',
    this.availableSeats = 0,
    this.totalSeats = 16,
    this.ticketPrice = 0,
    this.rating = 4.8,
    this.pickupPoint = '',
    this.dropoffPoint = '',
    this.amenities = const [],
    this.policy = '',
    this.imageUrl = '',
    this.status = 'Active',
  });

  final int scheduleId;
  final int routeId;
  final int vehicleId;
  final String departureLocationName;
  final String destinationLocationName;
  final String vehicleName;
  final String vehicleType;
  final String operatorName;
  final DateTime? departureDate;
  final String departureTime;
  final String arrivalTime;
  final String durationLabel;
  final int availableSeats;
  final int totalSeats;
  final double ticketPrice;
  final double rating;
  final String pickupPoint;
  final String dropoffPoint;
  final List<String> amenities;
  final String policy;
  final String imageUrl;
  final String status;

  String get routeTitle => '$departureLocationName → $destinationLocationName';

  bool get isPast => AppHelpers.isScheduleInPast(departureDate, departureTime);
  bool get isUpcoming => !isPast;

  String get resolvedImage => ApiConstants.resolveImageUrl(
        imageUrl,
        fallback: AppConstants.fallbackTransportImage,
      );

  factory TransportSchedule.fromJson(Map<String, dynamic> json) {
    final rawAmenities = json['amenities'];
    final amenities = <String>[];
    if (rawAmenities is List) {
      amenities.addAll(rawAmenities.map((e) => e.toString()));
    } else if (rawAmenities is String && rawAmenities.trim().isNotEmpty) {
      amenities.addAll(
        rawAmenities.split(RegExp(r'[,;\n]+')).map((e) => e.trim()).where((e) => e.isNotEmpty),
      );
    }

    return TransportSchedule(
      scheduleId: AppHelpers.toInt(json['scheduleId'] ?? json['id']),
      routeId: AppHelpers.toInt(json['routeId']),
      vehicleId: AppHelpers.toInt(json['vehicleId']),
      departureLocationName: (json['departureLocationName'] ?? json['origin'] ?? json['fromLocation'] ?? '').toString(),
      destinationLocationName: (json['destinationLocationName'] ?? json['destination'] ?? json['toLocation'] ?? '').toString(),
      vehicleName: (json['vehicleName'] ?? json['operatorName'] ?? 'Karnel Express').toString(),
      vehicleType: (json['vehicleType'] ?? 'Limousine').toString(),
      operatorName: (json['operatorName'] ?? json['vehicleName'] ?? 'Karnel Transport').toString(),
      departureDate: AppHelpers.tryParseDate(json['departureDate']),
      departureTime: (json['departureTime'] ?? '').toString(),
      arrivalTime: (json['arrivalTime'] ?? '').toString(),
      durationLabel: (json['durationLabel'] ?? json['estimatedDuration'] ?? '').toString(),
      availableSeats: AppHelpers.toInt(json['availableSeats'], 12),
      totalSeats: AppHelpers.toInt(json['totalSeats'] ?? json['seatCapacity'], 16),
      ticketPrice: AppHelpers.toDouble(json['ticketPrice'] ?? json['price']),
      rating: AppHelpers.toDouble(json['rating'], 4.8),
      pickupPoint: (json['pickupPoint'] ?? json['departureStation'] ?? '').toString(),
      dropoffPoint: (json['dropoffPoint'] ?? json['arrivalStation'] ?? '').toString(),
      amenities: amenities.isNotEmpty ? amenities : const ['Free Wi-Fi', 'A/C', 'USB Charging', 'Bottled Water'],
      policy: (json['policy'] ?? 'Free cancellation up to 24 hours before departure. Please arrive 20 minutes early.').toString(),
      imageUrl: (json['imageUrl'] ?? json['thumbnailUrl'] ?? '').toString(),
      status: (json['status'] ?? 'Active').toString(),
    );
  }
}
