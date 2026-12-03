import 'package:flutter/material.dart';
import '../core/storage/local_storage.dart';

class LocaleProvider extends ChangeNotifier {
  LocaleProvider(this._localStorage);

  final LocalStorage _localStorage;

  Locale _locale = const Locale('en');

  Locale get locale => _locale;
  String get languageCode => _locale.languageCode;
  bool get isVietnamese => _locale.languageCode == 'vi';

  Future<void> initialize() async {
    final saved = await _localStorage.getLocaleCode();
    if (saved == 'vi' || saved == 'en') {
      _locale = Locale(saved!);
      notifyListeners();
    }
  }

  Future<void> setLanguage(String code) async {
    if (code != 'en' && code != 'vi') return;
    if (_locale.languageCode == code) return;
    _locale = Locale(code);
    await _localStorage.saveLocaleCode(code);
    notifyListeners();
  }
}
