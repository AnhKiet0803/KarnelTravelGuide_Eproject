import '../core/constants/api_constants.dart';
import '../core/constants/app_constants.dart';
import '../core/utils/helpers.dart';

class TourItinerary {
  const TourItinerary({
    required this.itineraryId,
    required this.dayNumber,
    required this.title,
    this.description = '',
    this.mealsIncluded = '',
  });

  final int itineraryId;
  final int dayNumber;
  final String title;
  final String description;
  final String mealsIncluded;

  factory TourItinerary.fromJson(Map<String, dynamic> json) {
    return TourItinerary(
      itineraryId: AppHelpers.toInt(json['itineraryId'] ?? json['id']),
      dayNumber: AppHelpers.toInt(json['dayNumber'], 1),
      title: (json['title'] ?? 'Day ${json['dayNumber'] ?? 1}').toString(),
      description: (json['description'] ?? '').toString(),
      mealsIncluded: (json['mealsIncluded'] ?? '').toString(),
    );
  }
}

class TourDeparture {
  const TourDeparture({
    required this.departureId,
    required this.departureDate,
    this.returnDate,
    this.maxSlots = 20,
    this.bookedSlots = 0,
    this.remainingSlots = 20,
    this.priceOverride,
    this.status = 'Open',
  });

  final int departureId;
  final DateTime? departureDate;
  final DateTime? returnDate;
  final int maxSlots;
  final int bookedSlots;
  final int remainingSlots;
  final double? priceOverride;
  final String status;

  bool get isPast => AppHelpers.isDateInPast(departureDate);
  bool get isUpcoming => !isPast;

  factory TourDeparture.fromJson(Map<String, dynamic> json) {
    final max = AppHelpers.toInt(json['maxSlots'], 20);
    final booked = AppHelpers.toInt(json['bookedSlots']);
    final remaining = json['remainingSlots'] != null
        ? AppHelpers.toInt(json['remainingSlots'])
        : (max - booked).clamp(0, max);

    return TourDeparture(
      departureId: AppHelpers.toInt(json['departureId'] ?? json['id']),
      departureDate: AppHelpers.tryParseDate(json['departureDate']),
      returnDate: AppHelpers.tryParseDate(json['returnDate']),
      maxSlots: max,
      bookedSlots: booked,
      remainingSlots: remaining,
      priceOverride: json['priceOverride'] != null ? AppHelpers.toDouble(json['priceOverride']) : null,
      status: (json['status'] ?? 'Open').toString(),
    );
  }
}

class TourIncludedService {
  const TourIncludedService({
    required this.tourServiceId,
    this.serviceRole = '',
    this.providerId,
    this.providerName = '',
    this.vehicleId,
    this.vehicleName = '',
    this.note = '',
  });

  final int tourServiceId;
  final String serviceRole;
  final int? providerId;
  final String providerName;
  final int? vehicleId;
  final String vehicleName;
  final String note;

  factory TourIncludedService.fromJson(Map<String, dynamic> json) {
    return TourIncludedService(
      tourServiceId: AppHelpers.toInt(json['tourServiceId'] ?? json['id']),
      serviceRole: (json['serviceRole'] ?? '').toString(),
      providerId: json['providerId'] != null ? AppHelpers.toInt(json['providerId']) : null,
      providerName: (json['providerName'] ?? '').toString(),
      vehicleId: json['vehicleId'] != null ? AppHelpers.toInt(json['vehicleId']) : null,
      vehicleName: (json['vehicleName'] ?? '').toString(),
      note: (json['note'] ?? '').toString(),
    );
  }
}

class TourSpotLink {
  const TourSpotLink({
    required this.tourSpotId,
    required this.spotId,
    required this.spotName,
    this.thumbnailUrl = '',
    this.visitDay = 1,
    this.note = '',
  });

  final int tourSpotId;
  final int spotId;
  final String spotName;
  final String thumbnailUrl;
  final int visitDay;
  final String note;

  factory TourSpotLink.fromJson(Map<String, dynamic> json) {
    return TourSpotLink(
      tourSpotId: AppHelpers.toInt(json['tourSpotId'] ?? json['id']),
      spotId: AppHelpers.toInt(json['spotId']),
      spotName: (json['spotName'] ?? '').toString(),
      thumbnailUrl: (json['thumbnailUrl'] ?? '').toString(),
      visitDay: AppHelpers.toInt(json['visitDay'], 1),
      note: (json['note'] ?? '').toString(),
    );
  }
}

class TourModel {
  const TourModel({
    required this.tourId,
    required this.tourName,
    this.tourCode = '',
    this.departureLocationId = 0,
    this.departureLocationName = '',
    this.destinationLocationId = 0,
    this.destinationLocationName = '',
    this.durationDays = 1,
    this.durationNights = 0,
    this.durationLabel = '',
    this.standardPrice = 0,
    this.effectivePrice = 0,
    this.isOnSale = false,
    this.promotionTitle = '',
    this.thumbnailUrl = '',
    this.shortIntro = '',
    this.overviewDescription = '',
    this.includedServices = '',
    this.excludedServices = '',
    this.tourPolicy = '',
    this.paymentPolicy = '',
    this.cancellationPolicy = '',
    this.isFeatured = false,
    this.isActive = true,
    this.itineraries = const [],
    this.departures = const [],
    this.includedServicesList = const [],
    this.tourSpots = const [],
  });

  final int tourId;
  final String tourName;
  final String tourCode;
  final int departureLocationId;
  final String departureLocationName;
  final int destinationLocationId;
  final String destinationLocationName;
  final int durationDays;
  final int durationNights;
  final String durationLabel;
  final double standardPrice;
  final double effectivePrice;
  final bool isOnSale;
  final String promotionTitle;
  final String thumbnailUrl;
  final String shortIntro;
  final String overviewDescription;
  final String includedServices;
  final String excludedServices;
  final String tourPolicy;
  final String paymentPolicy;
  final String cancellationPolicy;
  final bool isFeatured;
  final bool isActive;
  final List<TourItinerary> itineraries;
  final List<TourDeparture> departures;
  final List<TourIncludedService> includedServicesList;
  final List<TourSpotLink> tourSpots;

  double get displayPrice => effectivePrice > 0 ? effectivePrice : standardPrice;

  List<TourDeparture> get upcomingDepartures {
    final list = departures.where((d) => d.isUpcoming).toList();
    list.sort((a, b) {
      final da = a.departureDate;
      final db = b.departureDate;
      if (da == null && db == null) return 0;
      if (da == null) return 1;
      if (db == null) return -1;
      return da.compareTo(db);
    });
    return list;
  }

  bool get hasUpcomingDepartures => upcomingDepartures.isNotEmpty;

  String get displayDuration {
    if (durationLabel.trim().isNotEmpty) return durationLabel;
    if (durationNights > 0) return '${durationDays}D ${durationNights}N';
    return '$durationDays Days';
  }

  String get resolvedThumbnail => ApiConstants.resolveImageUrl(
        thumbnailUrl,
        fallback: AppConstants.fallbackTourImage,
      );

  factory TourModel.fromJson(Map<String, dynamic> json) {
    final standard = AppHelpers.toDouble(json['standardPrice'] ?? json['price']);
    final effective = AppHelpers.toDouble(json['effectivePrice'], standard);

    return TourModel(
      tourId: AppHelpers.toInt(json['tourId'] ?? json['id']),
      tourName: (json['tourName'] ?? json['name'] ?? '').toString(),
      tourCode: (json['tourCode'] ?? '').toString(),
      departureLocationId: AppHelpers.toInt(json['departureLocationId']),
      departureLocationName: (json['departureLocationName'] ?? '').toString(),
      destinationLocationId: AppHelpers.toInt(json['destinationLocationId']),
      destinationLocationName: (json['destinationLocationName'] ?? '').toString(),
      durationDays: AppHelpers.toInt(json['durationDays'], 1),
      durationNights: AppHelpers.toInt(json['durationNights']),
      durationLabel: (json['durationLabel'] ?? '').toString(),
      standardPrice: standard,
      effectivePrice: effective,
      isOnSale: AppHelpers.toBool(json['isOnSale']) || (effective > 0 && effective < standard),
      promotionTitle: (json['promotionTitle'] ?? '').toString(),
      thumbnailUrl: (json['thumbnailUrl'] ?? json['imageUrl'] ?? '').toString(),
      shortIntro: (json['shortIntro'] ?? json['shortDescription'] ?? '').toString(),
      overviewDescription: (json['overviewDescription'] ?? json['description'] ?? '').toString(),
      includedServices: (json['includedServices'] ?? '').toString(),
      excludedServices: (json['excludedServices'] ?? '').toString(),
      tourPolicy: (json['tourPolicy'] ?? '').toString(),
      paymentPolicy: (json['paymentPolicy'] ?? '').toString(),
      cancellationPolicy: (json['cancellationPolicy'] ?? '').toString(),
      isFeatured: AppHelpers.toBool(json['isFeatured']),
      isActive: AppHelpers.toBool(json['isActive'], true),
      itineraries: (json['itineraries'] as List? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(TourItinerary.fromJson)
          .toList()
        ..sort((a, b) => a.dayNumber.compareTo(b.dayNumber)),
      departures: (json['departures'] as List? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(TourDeparture.fromJson)
          .toList(),
      includedServicesList: ((json['includedServicesList'] ?? json['tourServices']) as List? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(TourIncludedService.fromJson)
          .toList(),
      tourSpots: (json['tourSpots'] as List? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(TourSpotLink.fromJson)
          .toList(),
    );
  }
}
