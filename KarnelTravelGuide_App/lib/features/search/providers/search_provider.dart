import 'package:flutter/foundation.dart';
import '../../../core/utils/helpers.dart';
import '../../../models/ai_models.dart';
import '../../../models/location.dart';
import '../../../models/service_provider.dart';
import '../../../models/tour.dart';
import '../../../models/tourist_spot.dart';
import '../../../services/ai_service.dart';
import '../../../services/provider_service.dart';
import '../../../services/spot_service.dart';
import '../../../services/tour_service.dart';

class SearchProvider extends ChangeNotifier {
  SearchProvider({
    required this._spotService,
    required this._tourService,
    required this._providerService,
    required this._aiService,
  });

  final SpotService _spotService;
  final TourService _tourService;
  final ProviderService _providerService;
  final AiService _aiService;

  List<TouristSpot> _allSpots = const [];
  List<TourModel> _allTours = const [];
  List<ServiceProviderModel> _allServices = const [];
  List<LocationModel> _locations = const [];

  List<TouristSpot> _spots = const [];
  List<TourModel> _tours = const [];
  List<ServiceProviderModel> _services = const [];
  AiSmartSearchResponse? _aiResult;

  bool _loadedCatalog = false;
  bool _isSearching = false;
  bool _isAiSearching = false;
  String? _error;
  String? _aiError;

  String _lastQuery = '';
  String _serviceType = '';
  int? _locationId;
  int? _minStars;
  double? _maxPrice;
  String _sortBy = 'recommended';

  List<TouristSpot> get spots => _spots;
  List<TourModel> get tours => _tours;
  List<ServiceProviderModel> get services => _services;
  List<LocationModel> get locations => _locations;
  AiSmartSearchResponse? get aiResult => _aiResult;
  bool get isSearching => _isSearching;
  bool get isAiSearching => _isAiSearching;
  String? get error => _error;
  String? get aiError => _aiError;

  String get lastQuery => _lastQuery;
  String get serviceType => _serviceType;
  int? get locationId => _locationId;
  int? get minStars => _minStars;
  double? get maxPrice => _maxPrice;
  String get sortBy => _sortBy;

  int get totalCount => _spots.length + _tours.length + _services.length;

  Future<void> runClassicSearch(String query, {bool forceRefresh = false}) async {
    _lastQuery = query.trim();
    _isSearching = true;
    _error = null;
    notifyListeners();

    if (!_loadedCatalog || forceRefresh) {
      String? lastErr;
      int failureCount = 0;

      Future<void> loadSpots() async {
        try {
          _allSpots = await _spotService.getSpots(pageSize: 500);
        } catch (e) {
          failureCount++;
          lastErr = e.toString();
        }
      }

      Future<void> loadTours() async {
        try {
          _allTours = await _tourService.getTours(pageSize: 500);
        } catch (e) {
          failureCount++;
          lastErr = e.toString();
        }
      }

      Future<void> loadServices() async {
        try {
          _allServices = await _providerService.getProviders(pageSize: 500);
        } catch (e) {
          failureCount++;
          lastErr = e.toString();
        }
      }

      Future<void> loadLocations() async {
        try {
          _locations = await _spotService.getLocations();
        } catch (_) {}
      }

      await Future.wait([
        loadSpots(),
        loadTours(),
        loadServices(),
        loadLocations(),
      ]);

      if (failureCount == 3) {
        _error = lastErr ?? 'Cannot reach the server. Please try again.';
      } else {
        _loadedCatalog = true;
      }
    }

    _applyFilters();
    _isSearching = false;
    notifyListeners();
  }

  void setServiceType(String type) {
    _serviceType = type;
    _applyFilters();
    notifyListeners();
  }

  void setLocation(int? id) {
    _locationId = id;
    _applyFilters();
    notifyListeners();
  }

  void setMinStars(int? stars) {
    _minStars = stars;
    _applyFilters();
    notifyListeners();
  }

  void setMaxPrice(String raw) {
    _maxPrice = double.tryParse(raw.trim());
    _applyFilters();
    notifyListeners();
  }

  void setSortBy(String sort) {
    _sortBy = sort;
    _applyFilters();
    notifyListeners();
  }

  void resetFilters() {
    _lastQuery = '';
    _serviceType = '';
    _locationId = null;
    _minStars = null;
    _maxPrice = null;
    _sortBy = 'recommended';
    _applyFilters();
    notifyListeners();
  }

  void _applyFilters() {
    final q = AppHelpers.normalizeForSearch(_lastQuery);

    // 1. Spots
    _spots = _allSpots.where((s) {
      if (_locationId != null && s.locationId != _locationId) return false;
      if (q.isNotEmpty) {
        final haystack = AppHelpers.normalizeForSearch(
          '${s.spotName} ${s.locationName} ${s.categoryName} ${s.shortSummary} ${s.address}',
        );
        if (!haystack.contains(q)) return false;
      }
      return true;
    }).toList();

    // 2. Tours
    final filteredTours = _allTours.where((t) {
      if (_locationId != null &&
          t.destinationLocationId != _locationId &&
          t.departureLocationId != _locationId) {
        return false;
      }
      if (_maxPrice != null && t.displayPrice > _maxPrice!) return false;
      if (q.isNotEmpty) {
        final haystack = AppHelpers.normalizeForSearch(
          '${t.tourName} ${t.tourCode} ${t.destinationLocationName} ${t.departureLocationName} ${t.shortIntro}',
        );
        if (!haystack.contains(q)) return false;
      }
      return true;
    }).toList();

    if (_sortBy == 'price_asc') {
      filteredTours.sort((a, b) => a.displayPrice.compareTo(b.displayPrice));
    } else if (_sortBy == 'price_desc') {
      filteredTours.sort((a, b) => b.displayPrice.compareTo(a.displayPrice));
    }
    _tours = filteredTours;

    // 3. Services (Hotels, Resorts, Restaurants)
    final filteredServices = _allServices.where((p) {
      if (_serviceType.isNotEmpty &&
          p.serviceType.toLowerCase() != _serviceType.toLowerCase()) {
        return false;
      }
      if (_locationId != null && p.locationId != _locationId) return false;
      if (_minStars != null && p.starRating < _minStars!) return false;
      if (_maxPrice != null && p.minPrice > _maxPrice!) return false;
      if (q.isNotEmpty) {
        final haystack = AppHelpers.normalizeForSearch(
          '${p.providerName} ${p.locationName} ${p.serviceType} ${p.address} ${p.shortIntro} ${p.amenities.join(' ')}',
        );
        if (!haystack.contains(q)) return false;
      }
      return true;
    }).toList();

    switch (_sortBy) {
      case 'price_asc':
        filteredServices.sort((a, b) => a.minPrice.compareTo(b.minPrice));
      case 'price_desc':
        filteredServices.sort((a, b) => b.minPrice.compareTo(a.minPrice));
      case 'rating':
        filteredServices.sort((a, b) => b.starRating.compareTo(a.starRating));
    }
    _services = filteredServices;
  }

  Future<void> runAiSmartSearch(String query) async {
    if (query.trim().isEmpty) return;
    _isAiSearching = true;
    _aiError = null;
    notifyListeners();

    try {
      _aiResult = await _aiService.smartSearch(query);
    } catch (e) {
      _aiError = e.toString();
    } finally {
      _isAiSearching = false;
      notifyListeners();
    }
  }
}
