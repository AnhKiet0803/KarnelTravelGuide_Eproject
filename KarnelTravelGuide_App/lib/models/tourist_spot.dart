import '../core/constants/api_constants.dart';
import '../core/constants/app_constants.dart';
import '../core/utils/helpers.dart';

class TouristSpot {
  const TouristSpot({
    required this.spotId,
    required this.spotName,
    this.locationId = 0,
    this.locationName = '',
    this.categoryId = 0,
    this.categoryName = '',
    this.address = '',
    this.shortSummary = '',
    this.detailedDescription = '',
    this.openingHours = '',
    this.ticketPriceInfo = '',
    this.bestTimeToVisit = '',
    this.thumbnailUrl = '',
    this.galleryUrls = const [],
    this.highlights = const [],
    this.rating = 4.8,
    this.latitude,
    this.longitude,
    this.isFeatured = false,
  });

  final int spotId;
  final String spotName;
  final int locationId;
  final String locationName;
  final int categoryId;
  final String categoryName;
  final String address;
  final String shortSummary;
  final String detailedDescription;
  final String openingHours;
  final String ticketPriceInfo;
  final String bestTimeToVisit;
  final String thumbnailUrl;
  final List<String> galleryUrls;
  final List<String> highlights;
  final double rating;
  final double? latitude;
  final double? longitude;
  final bool isFeatured;

  String get resolvedThumbnail => ApiConstants.resolveImageUrl(
        thumbnailUrl,
        fallback: AppConstants.fallbackDestinationImage,
      );

  List<String> get resolvedGallery {
    final urls = <String>[];
    if (thumbnailUrl.trim().isNotEmpty) {
      urls.add(resolvedThumbnail);
    }
    for (final url in galleryUrls) {
      final resolved = ApiConstants.resolveImageUrl(url);
      if (resolved.isNotEmpty && !urls.contains(resolved)) {
        urls.add(resolved);
      }
    }
    if (urls.isEmpty) {
      urls.add(AppConstants.fallbackDestinationImage);
    }
    return urls;
  }

  factory TouristSpot.fromJson(Map<String, dynamic> json) {
    final rawGallery = json['galleryImages'] ?? json['images'] ?? json['galleryUrls'];
    final gallery = <String>[];
    if (rawGallery is List) {
      for (final item in rawGallery) {
        if (item is String && item.trim().isNotEmpty) {
          gallery.add(item);
        } else if (item is Map && item['imageUrl'] != null) {
          gallery.add(item['imageUrl'].toString());
        }
      }
    }

    final rawHighlights = json['highlights'];
    final highlights = <String>[];
    if (rawHighlights is List) {
      highlights.addAll(rawHighlights.map((e) => e.toString()).where((e) => e.trim().isNotEmpty));
    } else if (rawHighlights is String && rawHighlights.trim().isNotEmpty) {
      highlights.addAll(
        rawHighlights.split(RegExp(r'[\n,;•]+')).map((e) => e.trim()).where((e) => e.isNotEmpty),
      );
    }

    return TouristSpot(
      spotId: AppHelpers.toInt(json['spotId'] ?? json['id']),
      spotName: (json['spotName'] ?? json['name'] ?? '').toString(),
      locationId: AppHelpers.toInt(json['locationId']),
      locationName: (json['locationName'] ?? json['location']?['locationName'] ?? '').toString(),
      categoryId: AppHelpers.toInt(json['categoryId']),
      categoryName: (json['categoryName'] ?? json['category']?['categoryName'] ?? '').toString(),
      address: (json['address'] ?? '').toString(),
      shortSummary: (json['shortSummary'] ?? json['summary'] ?? json['shortDescription'] ?? '').toString(),
      detailedDescription: (json['detailedDescription'] ?? json['description'] ?? '').toString(),
      openingHours: (json['openingHours'] ?? '').toString(),
      ticketPriceInfo: (json['ticketPriceInfo'] ?? json['admissionInfo'] ?? '').toString(),
      bestTimeToVisit: (json['bestTimeToVisit'] ?? '').toString(),
      thumbnailUrl: (json['thumbnailUrl'] ?? json['imageUrl'] ?? '').toString(),
      galleryUrls: gallery,
      highlights: highlights,
      rating: AppHelpers.toDouble(json['rating'] ?? json['averageRating'], 4.8),
      latitude: json['latitude'] != null ? AppHelpers.toDouble(json['latitude']) : null,
      longitude: json['longitude'] != null ? AppHelpers.toDouble(json['longitude']) : null,
      isFeatured: AppHelpers.toBool(json['isFeatured']),
    );
  }
}
