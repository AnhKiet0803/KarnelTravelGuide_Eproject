import 'package:flutter/foundation.dart';
import '../../../models/promotion.dart';
import '../../../models/tour.dart';
import '../../../services/promotion_service.dart';
import '../../../services/tour_service.dart';

class PromotionsProvider extends ChangeNotifier {
  PromotionsProvider(this._service, {this._tourService});

  final PromotionService _service;
  final TourService? _tourService;

  List<PromotionModel> _all = const [];
  final Map<int, TourModel> _toursById = {};
  bool _isLoading = false;
  String? _error;

  String _category = 'ALL';
  String _keyword = '';
  bool _showInactive = false;

  bool get isLoading => _isLoading;
  String? get error => _error;
  String get category => _category;
  bool get showInactive => _showInactive;

  TourModel? tourForPromo(PromotionModel promo) {
    if (promo.targetEntityId == null) return null;
    return _toursById[promo.targetEntityId];
  }

  List<PromotionModel> get filteredPromotions {
    final q = _keyword.trim().toLowerCase();
    return _all.where((p) {
      if (p.liveStatus == 'Expired') return false;
      if (!_showInactive && p.liveStatus != 'Active') return false;
      if (_category != 'ALL') {
        final target = p.targetType.toUpperCase();
        if (_category == 'HOTEL' && !target.contains('PROVIDER') && !target.contains('HOTEL')) {
          return false;
        } else if (_category == 'TRANSPORT' && !target.contains('SCHEDULE') && !target.contains('TRANSPORT')) {
          return false;
        } else if (_category == 'TOUR' && !target.contains('TOUR')) {
          return false;
        }
      }
      if (q.isNotEmpty &&
          !p.title.toLowerCase().contains(q) &&
          !p.promoCode.toLowerCase().contains(q) &&
          !p.description.toLowerCase().contains(q)) {
        return false;
      }
      return true;
    }).toList();
  }

  Future<void> loadPromotions() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final promos = await _service.getPromotions();
      if (_tourService != null) {
        try {
          final tours = await _tourService.getTours(pageSize: 200);
          _toursById
            ..clear()
            ..addEntries(tours.map((t) => MapEntry(t.tourId, t)));
        } catch (_) {}
      }

      _all = promos.map((p) {
        if (p.targetType == 'TOUR' && p.targetEntityId != null) {
          final tour = _toursById[p.targetEntityId];
          if (tour != null) {
            final orig = p.originalPrice ?? tour.standardPrice;
            final disc = p.discountedPrice ??
                (p.isPercentage
                    ? (orig * (1 - p.discountValue / 100)).clamp(0.0, orig)
                    : (orig - p.discountValue).clamp(0.0, orig));
            return p.copyWith(
              thumbnailUrl: p.thumbnailUrl.isNotEmpty ? p.thumbnailUrl : tour.thumbnailUrl,
              locationName: p.locationName.isNotEmpty ? p.locationName : tour.destinationLocationName,
              originalPrice: orig,
              discountedPrice: disc,
            );
          }
        }
        return p;
      }).toList();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setCategory(String cat) {
    _category = cat;
    notifyListeners();
  }

  void setKeyword(String v) {
    _keyword = v;
    notifyListeners();
  }

  void setShowInactive(bool v) {
    _showInactive = v;
    notifyListeners();
  }
}
