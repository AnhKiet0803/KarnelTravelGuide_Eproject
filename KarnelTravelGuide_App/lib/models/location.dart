import '../core/utils/helpers.dart';

class LocationModel {
  const LocationModel({
    required this.locationId,
    required this.locationName,
    this.region = '',
    this.country = 'Vietnam',
    this.description = '',
  });

  final int locationId;
  final String locationName;
  final String region;
  final String country;
  final String description;

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      locationId: AppHelpers.toInt(json['locationId'] ?? json['id']),
      locationName: (json['locationName'] ?? json['name'] ?? '').toString(),
      region: (json['region'] ?? '').toString(),
      country: (json['country'] ?? 'Vietnam').toString(),
      description: (json['description'] ?? '').toString(),
    );
  }
}

class CategoryTypeModel {
  const CategoryTypeModel({
    required this.categoryId,
    required this.categoryName,
    this.description = '',
  });

  final int categoryId;
  final String categoryName;
  final String description;

  factory CategoryTypeModel.fromJson(Map<String, dynamic> json) {
    return CategoryTypeModel(
      categoryId: AppHelpers.toInt(json['categoryId'] ?? json['id']),
      categoryName: (json['categoryName'] ?? json['name'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
    );
  }
}
