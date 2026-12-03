import 'package:flutter/foundation.dart';
import '../../../core/storage/local_storage.dart';
import '../../../models/location.dart';
import '../../../models/tourist_spot.dart';
import '../../../services/ai_service.dart';
import '../../../services/spot_service.dart';

class DestinationsProvider extends ChangeNotifier {
  DestinationsProvider({
    required this._spotService,
    required this._aiService,
    required this._localStorage,
  });

  final SpotService _spotService;
  final AiService _aiService;
  final LocalStorage _localStorage;

  List<TouristSpot> _allSpots = const [];
  List<LocationModel> _locations = const [];
  List<CategoryTypeModel> _categories = const [];
  Set<int> _savedIds = {};

  bool _isLoading = false;
  String? _error;

  String _keyword = '';
  int? _locationId;
  int? _categoryId;
  String _sortBy = 'recommended';

  List<LocationModel> get locations => _locations;
  List<CategoryTypeModel> get categories => _categories;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get keyword => _keyword;
  int? get locationId => _locationId;
  int? get categoryId => _categoryId;
  String get sortBy => _sortBy;

  bool isSaved(int spotId) => _savedIds.contains(spotId);

  List<TouristSpot> get filteredSpots {
    final q = _keyword.trim().toLowerCase();
    final list = _allSpots.where((s) {
      if (q.isNotEmpty &&
          !s.spotName.toLowerCase().contains(q) &&
          !s.locationName.toLowerCase().contains(q) &&
          !s.categoryName.toLowerCase().contains(q)) {
        return false;
      }
      if (_locationId != null && s.locationId != _locationId) return false;
      if (_categoryId != null && s.categoryId != _categoryId) return false;
      return true;
    }).toList();

    if (_sortBy == 'az') {
      list.sort((a, b) => a.spotName.compareTo(b.spotName));
    } else if (_sortBy == 'za') {
      list.sort((a, b) => b.spotName.compareTo(a.spotName));
    }
    return list;
  }

  Future<void> loadAll({String? initialKeyword}) async {
    if (initialKeyword != null) _keyword = initialKeyword;
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final results = await Future.wait([
        _spotService.getSpots(),
        _spotService.getLocations(),
        _spotService.getCategories(),
        _localStorage.getSavedSpotIds(),
      ]);
      _allSpots = results[0] as List<TouristSpot>;
      _locations = results[1] as List<LocationModel>;
      _categories = results[2] as List<CategoryTypeModel>;
      _savedIds = results[3] as Set<int>;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setKeyword(String v) {
    _keyword = v;
    notifyListeners();
  }

  void setLocation(int? id) {
    _locationId = id;
    notifyListeners();
  }

  void setCategory(int? id) {
    _categoryId = id;
    notifyListeners();
  }

  void setSortBy(String value) {
    _sortBy = value;
    notifyListeners();
  }

  void resetFilters() {
    _keyword = '';
    _locationId = null;
    _categoryId = null;
    _sortBy = 'recommended';
    notifyListeners();
  }

  Future<TouristSpot> loadSpotDetail(int id) async {
    await _localStorage.addRecentlyViewed('SPOT', id);
    _aiService.trackExperienceView('SPOT', id);
    return _spotService.getSpotById(id);
  }

  Future<void> toggleSaved(int spotId) async {
    final saved = await _localStorage.toggleSavedSpot(spotId);
    if (saved) {
      _savedIds.add(spotId);
    } else {
      _savedIds.remove(spotId);
    }
    notifyListeners();
  }
}
