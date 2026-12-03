import 'package:flutter/foundation.dart';
import '../../../core/network/api_client.dart';
import '../../../core/storage/local_storage.dart';
import '../../../models/user.dart';
import '../../../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider({
    required this._authService,
    required this._apiClient,
    required this._localStorage,
  });

  final AuthService _authService;
  final ApiClient _apiClient;
  final LocalStorage _localStorage;

  User? _user;
  bool _initialized = false;
  bool _isLoading = false;
  String? _error;

  User? get user => _user;
  bool get isAuthenticated => _user != null;
  bool get initialized => _initialized;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> initialize() async {
    if (_initialized) return;
    final savedToken = await _localStorage.getToken();
    if (savedToken != null && savedToken.isNotEmpty) {
      _apiClient.setToken(savedToken);
      try {
        final current = await _authService.getCurrentUser();
        if (current != null) {
          _user = current;
        } else {
          await _localStorage.clearToken();
          _apiClient.setToken(null);
        }
      } catch (_) {
        await _localStorage.clearToken();
        _apiClient.setToken(null);
      }
    }
    _initialized = true;
    notifyListeners();
  }

  Future<bool> login(String usernameOrEmail, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await _authService.login(
        usernameOrEmail: usernameOrEmail,
        password: password,
      );
      _apiClient.setToken(result.token);
      await _localStorage.saveToken(result.token);
      // /auth/login returns AuthResponse without phone/address; fetch /auth/me for full profile.
      try {
        final fullProfile = await _authService.getCurrentUser();
        _user = fullProfile ?? result.user;
      } catch (_) {
        _user = result.user;
      }
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> register({
    required String username,
    required String password,
    required String fullName,
    required String email,
    String? phone,
    String? address,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _authService.register(
        username: username,
        password: password,
        fullName: fullName,
        email: email,
        phone: phone,
        address: address,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> refreshProfile() async {
    if (!isAuthenticated) return;
    try {
      final current = await _authService.getCurrentUser();
      if (current != null) {
        _user = current;
        notifyListeners();
      }
    } catch (_) {}
  }

  Future<bool> updateProfile({
    required String fullName,
    String? phone,
    String? address,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _user = await _authService.updateProfile(
        fullName: fullName,
        phone: phone,
        address: address,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _authService.changePassword(
        oldPassword: oldPassword,
        newPassword: newPassword,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> forgotPassword(String email) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _authService.forgotPassword(email);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> resetPassword(String token, String newPassword) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _authService.resetPassword(token: token, newPassword: newPassword);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    await _authService.logout();
    await _localStorage.clearToken();
    _apiClient.setToken(null);
    _user = null;
    _error = null;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
