import 'package:flutter/foundation.dart';
import '../../../core/storage/local_storage.dart';
import '../../../models/location.dart';
import '../../../models/tour.dart';
import '../../../services/ai_service.dart';
import '../../../services/spot_service.dart';
import '../../../services/tour_service.dart';

class ToursProvider extends ChangeNotifier {
  ToursProvider({
    required this._tourService,
    required this._spotService,
    required this._aiService,
    required this._localStorage,
  });

  final TourService _tourService;
  final SpotService _spotService;
  final AiService _aiService;
  final LocalStorage _localStorage;

  List<TourModel> _allTours = const [];
  List<LocationModel> _locations = const [];
  bool _isLoading = false;
  String? _error;

  String _keyword = '';
  int? _destinationId;
  double? _maxBudget;
  String _sortBy = 'recommended';

  List<LocationModel> get locations => _locations;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int? get destinationId => _destinationId;
  String get sortBy => _sortBy;

  List<TourModel> get filteredTours {
    final q = _keyword.trim().toLowerCase();
    final list = _allTours.where((t) {
      if (q.isNotEmpty &&
          !t.tourName.toLowerCase().contains(q) &&
          !t.tourCode.toLowerCase().contains(q) &&
          !t.destinationLocationName.toLowerCase().contains(q)) {
        return false;
      }
      if (_destinationId != null && t.destinationLocationId != _destinationId) return false;
      if (_maxBudget != null && t.displayPrice > _maxBudget!) return false;
      return true;
    }).toList();

    switch (_sortBy) {
      case 'price_asc':
        list.sort((a, b) => a.displayPrice.compareTo(b.displayPrice));
      case 'price_desc':
        list.sort((a, b) => b.displayPrice.compareTo(a.displayPrice));
      case 'az':
        list.sort((a, b) => a.tourName.compareTo(b.tourName));
      case 'za':
        list.sort((a, b) => b.tourName.compareTo(a.tourName));
    }
    return list;
  }

  Future<void> loadTours({String? initialKeyword}) async {
    if (initialKeyword != null) _keyword = initialKeyword;
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final results = await Future.wait([
        _tourService.getTours(),
        _spotService.getLocations(),
      ]);
      _allTours = results[0] as List<TourModel>;
      _locations = results[1] as List<LocationModel>;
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

  void setDestination(int? id) {
    _destinationId = id;
    notifyListeners();
  }

  void setMaxBudget(String raw) {
    _maxBudget = double.tryParse(raw.trim());
    notifyListeners();
  }

  void setSortBy(String value) {
    _sortBy = value;
    notifyListeners();
  }

  void resetFilters() {
    _keyword = '';
    _destinationId = null;
    _maxBudget = null;
    _sortBy = 'recommended';
    notifyListeners();
  }

  Future<TourModel> loadTourDetail(int id) async {
    await _localStorage.addRecentlyViewed('TOUR', id);
    _aiService.trackExperienceView('TOUR', id);
    return _tourService.getTourById(id);
  }
}
