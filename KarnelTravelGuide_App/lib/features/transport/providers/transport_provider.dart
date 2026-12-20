import 'package:flutter/foundation.dart';
import '../../../models/transport.dart';
import '../../../services/transport_service.dart';

class TransportProvider extends ChangeNotifier {
  TransportProvider(this._service);

  final TransportService _service;

  List<TransportSchedule> _allSchedules = const [];
  bool _isLoading = false;
  String? _error;

  String _vehicleType = 'All';
  String _fromCity = '';
  String _toCity = '';
  bool _availableOnly = true;
  String _sortBy = 'recommended';

  bool get isLoading => _isLoading;
  String? get error => _error;
  String get vehicleType => _vehicleType;
  String get fromCity => _fromCity;
  String get toCity => _toCity;
  bool get availableOnly => _availableOnly;
  String get sortBy => _sortBy;

  List<String> get cities {
    final set = <String>{};
    for (final s in _allSchedules) {
      if (s.departureLocationName.isNotEmpty) set.add(s.departureLocationName);
      if (s.destinationLocationName.isNotEmpty) set.add(s.destinationLocationName);
    }
    return set.toList()..sort();
  }

  List<TransportSchedule> get filteredSchedules {
    final list = _allSchedules.where((s) {
      if (s.isPast) return false;
      if (_vehicleType != 'All' &&
          !s.vehicleType.toLowerCase().contains(_vehicleType.toLowerCase())) {
        return false;
      }
      if (_fromCity.isNotEmpty &&
          !s.departureLocationName.toLowerCase().contains(_fromCity.toLowerCase())) {
        return false;
      }
      if (_toCity.isNotEmpty &&
          !s.destinationLocationName.toLowerCase().contains(_toCity.toLowerCase())) {
        return false;
      }
      if (_availableOnly && s.availableSeats <= 0) return false;
      return true;
    }).toList();

    switch (_sortBy) {
      case 'price_asc':
        list.sort((a, b) => a.ticketPrice.compareTo(b.ticketPrice));
      case 'price_desc':
        list.sort((a, b) => b.ticketPrice.compareTo(a.ticketPrice));
      case 'earliest':
        list.sort((a, b) {
          final dateCmp = (a.departureDate ?? DateTime(9999))
              .compareTo(b.departureDate ?? DateTime(9999));
          if (dateCmp != 0) return dateCmp;
          return a.departureTime.compareTo(b.departureTime);
        });
    }
    return list;
  }

  Future<void> loadSchedules({String? initialKeyword}) async {
    if (initialKeyword != null && initialKeyword.isNotEmpty) {
      _fromCity = initialKeyword;
    }
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _allSchedules = await _service.getSchedules();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setVehicleType(String type) {
    _vehicleType = type;
    notifyListeners();
  }

  void setFromCity(String v) {
    _fromCity = v;
    notifyListeners();
  }

  void setToCity(String v) {
    _toCity = v;
    notifyListeners();
  }

  void swapCities() {
    final temp = _fromCity;
    _fromCity = _toCity;
    _toCity = temp;
    notifyListeners();
  }

  void setAvailableOnly(bool v) {
    _availableOnly = v;
    notifyListeners();
  }

  void setSortBy(String v) {
    _sortBy = v;
    notifyListeners();
  }

  void resetFilters() {
    _vehicleType = 'All';
    _fromCity = '';
    _toCity = '';
    _availableOnly = true;
    _sortBy = 'recommended';
    notifyListeners();
  }
}
