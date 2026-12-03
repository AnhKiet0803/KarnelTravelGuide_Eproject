import '../core/constants/api_constants.dart';
import '../core/constants/app_constants.dart';
import '../core/utils/helpers.dart';

class ServiceItemModel {
  const ServiceItemModel({
    required this.itemId,
    required this.providerId,
    required this.itemName,
    this.description = '',
    this.capacity = 2,
    this.basePrice = 0,
    this.totalQuantity = 1,
    this.bookedRooms = 0,
    this.availableRooms = 1,
    this.imageUrl = '',
    this.isActive = true,
    this.isAvailable = true,
  });

  final int itemId;
  final int providerId;
  final String itemName;
  final String description;
  final int capacity;
  final double basePrice;
  final int totalQuantity;
  final int bookedRooms;
  final int availableRooms;
  final String imageUrl;
  final bool isActive;
  final bool isAvailable;

  String get resolvedImage => ApiConstants.resolveImageUrl(
        imageUrl,
        fallback: AppConstants.fallbackHotelImage,
      );

  factory ServiceItemModel.fromJson(Map<String, dynamic> json) {
    final total = AppHelpers.toInt(json['totalQuantity'], 1);
    final booked = AppHelpers.toInt(json['bookedRooms']);
    final avail = json['availableRooms'] != null
        ? AppHelpers.toInt(json['availableRooms'])
        : (total - booked).clamp(0, total);

    return ServiceItemModel(
      itemId: AppHelpers.toInt(json['itemId'] ?? json['serviceItemId'] ?? json['id']),
      providerId: AppHelpers.toInt(json['providerId']),
      itemName: (json['itemName'] ?? json['name'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      capacity: AppHelpers.toInt(json['capacity'], 2),
      basePrice: AppHelpers.toDouble(json['basePrice'] ?? json['price']),
      totalQuantity: total,
      bookedRooms: booked,
      availableRooms: avail,
      imageUrl: (json['imageUrl'] ?? json['thumbnailUrl'] ?? '').toString(),
      isActive: AppHelpers.toBool(json['isActive'], true),
      isAvailable: AppHelpers.toBool(json['isAvailable'], avail > 0),
    );
  }
}

class ServiceProviderModel {
  const ServiceProviderModel({
    required this.providerId,
    required this.providerName,
    required this.serviceType,
    this.locationId = 0,
    this.locationName = '',
    this.starRating = 4,
    this.address = '',
    this.phone = '',
    this.website = '',
    this.minPrice = 0,
    this.maxPrice = 0,
    this.shortIntro = '',
    this.detailedDescription = '',
    this.amenities = const [],
    this.checkInOutPolicy = '',
    this.thumbnailUrl = '',
    this.isActive = true,
    this.serviceItems = const [],
  });

  final int providerId;
  final String providerName;
  final String serviceType;
  final int locationId;
  final String locationName;
  final int starRating;
  final String address;
  final String phone;
  final String website;
  final double minPrice;
  final double maxPrice;
  final String shortIntro;
  final String detailedDescription;
  final List<String> amenities;
  final String checkInOutPolicy;
  final String thumbnailUrl;
  final bool isActive;
  final List<ServiceItemModel> serviceItems;

  String get fallbackImage {
    switch (serviceType.toLowerCase()) {
      case 'restaurant':
        return AppConstants.fallbackRestaurantImage;
      case 'resort':
        return AppConstants.fallbackResortImage;
      default:
        return AppConstants.fallbackHotelImage;
    }
  }

  String get resolvedThumbnail => ApiConstants.resolveImageUrl(
        thumbnailUrl,
        fallback: fallbackImage,
      );

  factory ServiceProviderModel.fromJson(Map<String, dynamic> json) {
    final rawAmenities = json['amenities'];
    final amenities = <String>[];
    if (rawAmenities is List) {
      amenities.addAll(rawAmenities.map((e) => e.toString().trim()).where((e) => e.isNotEmpty));
    } else if (rawAmenities is String && rawAmenities.trim().isNotEmpty) {
      amenities.addAll(
        rawAmenities.split(RegExp(r'[,;\n]+')).map((e) => e.trim()).where((e) => e.isNotEmpty),
      );
    }

    return ServiceProviderModel(
      providerId: AppHelpers.toInt(json['providerId'] ?? json['id']),
      providerName: (json['providerName'] ?? json['name'] ?? '').toString(),
      serviceType: (json['serviceType'] ?? 'Hotel').toString(),
      locationId: AppHelpers.toInt(json['locationId']),
      locationName: (json['locationName'] ?? '').toString(),
      starRating: AppHelpers.toInt(json['starRating'], 4),
      address: (json['address'] ?? '').toString(),
      phone: (json['phone'] ?? '').toString(),
      website: (json['website'] ?? '').toString(),
      minPrice: AppHelpers.toDouble(json['minPrice']),
      maxPrice: AppHelpers.toDouble(json['maxPrice']),
      shortIntro: (json['shortIntro'] ?? json['shortDescription'] ?? '').toString(),
      detailedDescription: (json['detailedDescription'] ?? json['description'] ?? '').toString(),
      amenities: amenities,
      checkInOutPolicy: (json['checkInOutPolicy'] ?? '').toString(),
      thumbnailUrl: (json['thumbnailUrl'] ?? json['imageUrl'] ?? '').toString(),
      isActive: AppHelpers.toBool(json['isActive'], true),
      serviceItems: (json['serviceItems'] as List? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(ServiceItemModel.fromJson)
          .toList(),
    );
  }
}
