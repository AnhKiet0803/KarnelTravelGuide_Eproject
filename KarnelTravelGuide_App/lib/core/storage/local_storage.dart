import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static const String _tokenKey = 'token';
  static const String _recentlyViewedKey = 'ktg_recently_viewed';
  static const String _savedSpotsKey = 'ktg_saved_spots';
  static const String _localeKey = 'ktg_locale';

  Future<String?> getLocaleCode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_localeKey);
  }

  Future<void> saveLocaleCode(String code) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_localeKey, code);
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }

  Future<List<Map<String, dynamic>>> getRecentlyViewed() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_recentlyViewedKey);
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = jsonDecode(raw);
      if (list is List) {
        return list.whereType<Map<String, dynamic>>().toList();
      }
    } catch (_) {}
    return [];
  }

  Future<void> addRecentlyViewed(String itemType, int itemId) async {
    final current = await getRecentlyViewed();
    current.removeWhere(
      (item) => item['itemType'] == itemType && item['itemId'] == itemId,
    );
    current.insert(0, {'itemType': itemType, 'itemId': itemId});
    final trimmed = current.take(12).toList();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_recentlyViewedKey, jsonEncode(trimmed));
  }

  Future<Set<int>> getSavedSpotIds() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_savedSpotsKey) ?? const [];
    return list.map(int.tryParse).whereType<int>().toSet();
  }

  Future<bool> toggleSavedSpot(int spotId) async {
    final prefs = await SharedPreferences.getInstance();
    final set = await getSavedSpotIds();
    final saved = !set.contains(spotId);
    if (saved) {
      set.add(spotId);
    } else {
      set.remove(spotId);
    }
    await prefs.setStringList(
      _savedSpotsKey,
      set.map((e) => e.toString()).toList(),
    );
    return saved;
  }
}
