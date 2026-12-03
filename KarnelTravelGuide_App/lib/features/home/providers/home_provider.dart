import 'package:flutter/foundation.dart';
import '../../../core/storage/local_storage.dart';
import '../../../models/ai_models.dart';
import '../../../models/tour.dart';
import '../../../models/tourist_spot.dart';
import '../../../services/ai_service.dart';
import '../../../services/spot_service.dart';
import '../../../services/tour_service.dart';

class HomeProvider extends ChangeNotifier {
  HomeProvider({
    required this._spotService,
    required this._tourService,
    required this._aiService,
    required this._localStorage,
  });

  final SpotService _spotService;
  final TourService _tourService;
  final AiService _aiService;
  final LocalStorage _localStorage;

  List<TouristSpot> _featuredSpots = const [];
  List<TourModel> _featuredTours = const [];
  List<AiRecommendationItem> _recommendations = const [];

  bool _isLoading = false;
  bool _loaded = false;
  String? _error;

  List<TouristSpot> get featuredSpots => _featuredSpots;
  List<TourModel> get featuredTours => _featuredTours;
  List<AiRecommendationItem> get recommendations => _recommendations;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadHomeData({bool force = false}) async {
    if (_loaded && !force) return;
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final recent = await _localStorage.getRecentlyViewed();
      final results = await Future.wait([
        _loadSpotsSafe(),
        _loadToursSafe(),
        _loadRecsSafe(recent),
      ]);
      _featuredSpots = results[0] as List<TouristSpot>;
      _featuredTours = results[1] as List<TourModel>;
      _recommendations = results[2] as List<AiRecommendationItem>;
      _loaded = true;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<List<TouristSpot>> _loadSpotsSafe() async {
    try {
      final featured = await _spotService.getFeaturedSpots();
      if (featured.isNotEmpty) return featured.take(6).toList();
      final all = await _spotService.getSpots(pageSize: 12);
      return all.take(6).toList();
    } catch (_) {
      return const [];
    }
  }

  Future<List<TourModel>> _loadToursSafe() async {
    try {
      final tours = await _tourService.getTours(pageSize: 12);
      final featured = tours.where((t) => t.isFeatured).toList();
      return (featured.isNotEmpty ? featured : tours).take(4).toList();
    } catch (_) {
      return const [];
    }
  }

  Future<List<AiRecommendationItem>> _loadRecsSafe(List<Map<String, dynamic>> recent) async {
    try {
      return await _aiService.getRecommendations(recentlyViewed: recent, count: 6);
    } catch (_) {
      return const [];
    }
  }
}
