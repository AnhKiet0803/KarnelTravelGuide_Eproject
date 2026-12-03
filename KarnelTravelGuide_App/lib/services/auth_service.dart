import '../core/constants/api_constants.dart';
import '../core/network/api_client.dart';
import '../models/user.dart';

class AuthResult {
  const AuthResult({required this.token, required this.user});
  final String token;
  final User user;
}

class AuthService {
  const AuthService(this._client);

  final ApiClient _client;

  Future<AuthResult> login({
    required String usernameOrEmail,
    required String password,
  }) async {
    try {
      final data = await _client.post(
        ApiConstants.login,
        body: {
          'usernameOrEmail': usernameOrEmail.trim(),
          'username': usernameOrEmail.trim(),
          'password': password,
        },
      );
      if (data is! Map<String, dynamic>) {
        throw const ApiException('Invalid login response.');
      }
      final token = (data['accessToken'] ?? data['token'] ?? '').toString();
      final userJson = data['user'] is Map<String, dynamic>
          ? data['user'] as Map<String, dynamic>
          : data;
      return AuthResult(token: token, user: User.fromJson(userJson));
    } on ApiException catch (e) {
      if (e.statusCode == 401) {
        throw const ApiException('Incorrect username or password.', 401);
      }
      rethrow;
    }
  }

  Future<void> register({
    required String username,
    required String password,
    required String fullName,
    required String email,
    String? phone,
    String? address,
  }) async {
    await _client.post(
      ApiConstants.register,
      body: {
        'username': username.trim(),
        'password': password,
        'fullName': fullName.trim(),
        'email': email.trim(),
        if (phone != null && phone.trim().isNotEmpty) 'phone': phone.trim(),
        if (address != null && address.trim().isNotEmpty) 'address': address.trim(),
      },
    );
  }

  Future<void> logout() async {
    try {
      await _client.post(ApiConstants.logout);
    } catch (_) {}
  }

  Future<User?> getCurrentUser() async {
    try {
      final data = await _client.get(ApiConstants.me);
      if (data is Map<String, dynamic>) {
        return User.fromJson(data);
      }
      return null;
    } on ApiException catch (e) {
      if (e.statusCode == 401 || e.statusCode == 404) return null;
      rethrow;
    }
  }

  Future<User> updateProfile({
    required String fullName,
    String? phone,
    String? address,
  }) async {
    final data = await _client.put(
      ApiConstants.profile,
      body: {
        'fullName': fullName.trim(),
        'phone': phone?.trim() ?? '',
        'address': address?.trim() ?? '',
      },
    );
    if (data is Map<String, dynamic>) {
      return User.fromJson(data);
    }
    final refreshed = await getCurrentUser();
    if (refreshed != null) return refreshed;
    throw const ApiException('Unable to load updated profile.');
  }

  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    await _client.post(
      ApiConstants.changePassword,
      body: {
        'oldPassword': oldPassword,
        'newPassword': newPassword,
      },
    );
  }

  Future<void> forgotPassword(String email) async {
    await _client.post(
      ApiConstants.forgotPassword,
      body: {'email': email.trim()},
    );
  }

  Future<void> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    await _client.post(
      ApiConstants.resetPassword,
      body: {
        'token': token.trim(),
        'newPassword': newPassword,
      },
    );
  }
}
