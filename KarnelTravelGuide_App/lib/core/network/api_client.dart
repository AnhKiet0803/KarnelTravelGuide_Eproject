import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';

class ApiException implements Exception {
  const ApiException(this.message, [this.statusCode = 0]);

  final String message;
  final int statusCode;

  @override
  String toString() => message;
}

class ApiClient {
  ApiClient({
    String? baseUrl,
    http.Client? httpClient,
    this._timeout = const Duration(seconds: 20),
  })  : _baseUrl = (baseUrl ?? ApiConstants.baseUrl).replaceAll(RegExp(r'/+$'), ''),
        _client = httpClient ?? http.Client();

  final String _baseUrl;
  final http.Client _client;
  final Duration _timeout;

  String? _token;

  String? get token => _token;

  void setToken(String? value) {
    _token = (value != null && value.trim().isNotEmpty) ? value.trim() : null;
  }

  Map<String, String> _buildHeaders([Map<String, String>? extra]) {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    if (_token != null && _token!.isNotEmpty) {
      headers['Authorization'] = 'Bearer $_token';
    }
    if (extra != null) {
      headers.addAll(extra);
    }
    return headers;
  }

  Uri _buildUri(String path, [Map<String, dynamic>? queryParameters]) {
    final normalizedPath = path.startsWith('/') ? path : '/$path';
    final uri = Uri.parse('$_baseUrl$normalizedPath');
    if (queryParameters == null || queryParameters.isEmpty) {
      return uri;
    }
    final filtered = <String, String>{};
    queryParameters.forEach((key, value) {
      if (value != null && value.toString().trim().isNotEmpty) {
        filtered[key] = value.toString().trim();
      }
    });
    if (filtered.isEmpty) return uri;
    return uri.replace(queryParameters: {...uri.queryParameters, ...filtered});
  }

  Future<dynamic> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    return _send(
      () => _client.get(
        _buildUri(path, queryParameters),
        headers: _buildHeaders(headers),
      ),
    );
  }

  Future<dynamic> post(
    String path, {
    Object? body,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    return _send(
      () => _client.post(
        _buildUri(path, queryParameters),
        headers: _buildHeaders(headers),
        body: body != null ? jsonEncode(body) : null,
      ),
    );
  }

  Future<dynamic> put(
    String path, {
    Object? body,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    return _send(
      () => _client.put(
        _buildUri(path, queryParameters),
        headers: _buildHeaders(headers),
        body: body != null ? jsonEncode(body) : null,
      ),
    );
  }

  Future<dynamic> delete(
    String path, {
    Object? body,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    return _send(
      () => _client.delete(
        _buildUri(path, queryParameters),
        headers: _buildHeaders(headers),
        body: body != null ? jsonEncode(body) : null,
      ),
    );
  }

  Future<dynamic> _send(Future<http.Response> Function() fn) async {
    http.Response response;
    try {
      response = await fn().timeout(_timeout);
    } on TimeoutException {
      throw const ApiException('Request timed out. Please try again.', 408);
    } catch (_) {
      throw const ApiException('Cannot reach the server. Please check your connection.', 0);
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      String message = 'Something went wrong. Please try again.';
      try {
        final decoded = jsonDecode(response.body);
        if (decoded is Map<String, dynamic>) {
          if (decoded['errors'] is Map) {
            final errorsMap = decoded['errors'] as Map;
            for (final entry in errorsMap.values) {
              if (entry is List && entry.isNotEmpty) {
                message = entry.first.toString();
                break;
              } else if (entry != null) {
                message = entry.toString();
                break;
              }
            }
          } else {
            message = (decoded['message'] ?? decoded['detail'] ?? decoded['title'] ?? message).toString();
          }
        }
      } catch (_) {}
      throw ApiException(message, response.statusCode);
    }

    if (response.statusCode == 204 || response.body.trim().isEmpty) {
      return null;
    }

    final decoded = jsonDecode(response.body);
    if (decoded is Map<String, dynamic> && decoded.containsKey('isSuccess')) {
      final isSuccess = decoded['isSuccess'] == true;
      if (!isSuccess) {
        throw ApiException(
          decoded['message']?.toString() ?? 'Operation failed.',
          response.statusCode,
        );
      }
      return decoded['data'];
    }
    return decoded;
  }

  /// Extracts a list from either a raw JSON array or a paged `{ items: [...] }` object.
  static List<dynamic> extractList(dynamic data) {
    if (data is List) return data;
    if (data is Map<String, dynamic>) {
      if (data['items'] is List) return data['items'] as List<dynamic>;
      if (data['data'] is List) return data['data'] as List<dynamic>;
    }
    return const [];
  }
}
