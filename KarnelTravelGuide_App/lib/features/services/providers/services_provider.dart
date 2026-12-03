import 'package:flutter/foundation.dart';
import '../../../core/storage/local_storage.dart';
import '../../../models/location.dart';
import '../../../models/service_provider.dart';
import '../../../services/ai_service.dart';
import '../../../services/provider_service.dart';
import '../../../services/spot_service.dart';

class ServicesProvider extends ChangeNotifier {
  ServicesProvider({
    required this._providerService,
    required this._spotService,
    required this._aiService,
    required this._localStorage,
  });

  final ProviderService _providerService;
  final SpotService _spotService;
  final AiService _aiService;
  final LocalStorage _localStorage;

  List<ServiceProviderModel> _allProviders = const [];
  List<LocationModel> _locations = const [];
  bool _isLoading = false;
  String? _error;

  String _serviceType = 'All';
  String _keyword = '';
  int? _locationId;
  int? _minStars;
  double? _maxBudget;
  String _sortBy = 'recommended';

  List<LocationModel> get locations => _locations;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get serviceType => _serviceType;
  int? get locationId => _locationId;
  int? get minStars => _minStars;
  String get sortBy => _sortBy;

  List<ServiceProviderModel> get filteredProviders {
    final q = _keyword.trim().toLowerCase();
    final list = _allProviders.where((p) {
      if (_serviceType != 'All' && p.serviceType.toLowerCase() != _serviceType.toLowerCase()) {
        return false;
      }
      if (q.isNotEmpty &&
          !p.providerName.toLowerCase().contains(q) &&
          !p.locationName.toLowerCase().contains(q) &&
          !p.address.toLowerCase().contains(q)) {
        return false;
      }
      if (_locationId != null && p.locationId != _locationId) return false;
      if (_minStars != null && p.starRating < _minStars!) return false;
      if (_maxBudget != null && p.minPrice > _maxBudget!) return false;
      return true;
    }).toList();

    switch (_sortBy) {
      case 'price_asc':
        list.sort((a, b) => a.minPrice.compareTo(b.minPrice));
      case 'price_desc':
        list.sort((a, b) => b.minPrice.compareTo(a.minPrice));
      case 'rating':
        list.sort((a, b) => b.starRating.compareTo(a.starRating));
    }
    return list;
  }

  Future<void> loadProviders({String? initialType, String? initialKeyword}) async {
    if (initialType != null && initialType.isNotEmpty) _serviceType = initialType;
    if (initialKeyword != null) _keyword = initialKeyword;

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final results = await Future.wait([
        _providerService.getProviders(),
        _spotService.getLocations(),
      ]);
      _allProviders = results[0] as List<ServiceProviderModel>;
      _locations = results[1] as List<LocationModel>;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setServiceType(String type) {
    _serviceType = type;
    notifyListeners();
  }

  void setKeyword(String v) {
    _keyword = v;
    notifyListeners();
  }

  void setLocation(int? id) {
    _locationId = id;
    notifyListeners();
  }

  void setMinStars(int? stars) {
    _minStars = stars;
    notifyListeners();
  }

  void setMaxBudget(String raw) {
    _maxBudget = double.tryParse(raw.trim());
    notifyListeners();
  }

  void setSortBy(String sort) {
    _sortBy = sort;
    notifyListeners();
  }

  void resetFilters() {
    _keyword = '';
    _locationId = null;
    _minStars = null;
    _maxBudget = null;
    _sortBy = 'recommended';
    notifyListeners();
  }

  Future<ServiceProviderModel> loadProviderDetail(int id) async {
    await _localStorage.addRecentlyViewed('SERVICE', id);
    _aiService.trackExperienceView('SERVICE', id);
    return _providerService.getProviderById(id);
  }

  Future<List<ServiceItemModel>> checkAvailableRooms({
    required int providerId,
    required String checkIn,
    required String checkOut,
  }) {
    return _providerService.getAvailableRooms(
      providerId: providerId,
      checkIn: checkIn,
      checkOut: checkOut,
    );
  }
}
