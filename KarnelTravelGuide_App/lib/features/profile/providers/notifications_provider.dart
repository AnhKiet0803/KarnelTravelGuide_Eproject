import 'package:flutter/foundation.dart';
import '../../../models/notification_item.dart';
import '../../../services/notification_service.dart';

class NotificationsProvider extends ChangeNotifier {
  NotificationsProvider(this._service);

  final NotificationService _service;

  List<NotificationItem> _items = const [];
  bool _isLoading = false;
  String? _error;
  String _selectedType = 'ALL';
  int _unreadCount = 0;

  List<NotificationItem> get items {
    if (_selectedType == 'ALL') return _items;
    return _items
        .where((n) => n.notificationType.toUpperCase() == _selectedType)
        .toList();
  }

  bool get isLoading => _isLoading;
  String? get error => _error;
  String get selectedType => _selectedType;
  int get unreadCount => _unreadCount;

  void setFilterType(String type) {
    _selectedType = type;
    notifyListeners();
  }

  Future<void> loadNotifications() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _items = await _service.getNotifications();
      _unreadCount = _items.where((e) => !e.isRead).length;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshUnreadCount() async {
    try {
      _unreadCount = await _service.getUnreadCount();
      notifyListeners();
    } catch (_) {}
  }

  Future<void> markAsRead(int id) async {
    try {
      await _service.markAsRead(id);
      _items = _items
          .map((item) => item.notificationId == id ? item.copyWith(isRead: true) : item)
          .toList();
      _unreadCount = _items.where((e) => !e.isRead).length;
      notifyListeners();
    } catch (_) {}
  }

  Future<void> markAllAsRead() async {
    try {
      await _service.markAllAsRead();
      _items = _items.map((item) => item.copyWith(isRead: true)).toList();
      _unreadCount = 0;
      notifyListeners();
    } catch (_) {}
  }
}
