// lib/services/api_client.dart
import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ApiClient {
  static final String baseUrl = dotenv.env['BASEURL'] ?? '';
  static const storage = FlutterSecureStorage();
  
  // Prevenir múltiples refresh simultáneos
  static bool _isRefreshing = false;


  /// GET Request con manejo automático de token
  static Future<http.Response> get(String endpoint, {Map<String, String>? headers}) async {
    return _makeRequest(() async {
      final token = await storage.read(key: 'access_token');
      final response = await http.get(
        Uri.parse('$baseUrl$endpoint'),
        headers: _buildHeaders(token, headers),
      );
      
      return response;
    });
  }

  /// POST Request con manejo automático de token
  static Future<http.Response> post(
    String endpoint, {
    required dynamic body,
    Map<String, String>? headers,
  }) async {
    return _makeRequest(() async {
      final token = await storage.read(key: 'access_token');
      final response = await http.post(
        Uri.parse('$baseUrl$endpoint'),
        headers: _buildHeaders(token, headers),
        body: jsonEncode(body),
      );
      return response;
    });
  }

  /// PUT Request con manejo automático de token
  static Future<http.Response> put(
    String endpoint, {
    required dynamic body,
    Map<String, String>? headers,
  }) async {
    return _makeRequest(() async {
      final token = await storage.read(key: 'access_token');
      final response = await http.put(
        Uri.parse('$baseUrl$endpoint'),
        headers: _buildHeaders(token, headers),
        body: jsonEncode(body),
      );
      return response;
    });
  }

  /// DELETE Request con manejo automático de token
  static Future<http.Response> delete(String endpoint, {Map<String, String>? headers}) async {
    return _makeRequest(() async {
      final token = await storage.read(key: 'access_token');
      final response = await http.delete(
        Uri.parse('$baseUrl$endpoint'),
        headers: _buildHeaders(token, headers),
      );
      return response;
    });
  }

  /// PATCH Request con manejo automático de token
  static Future<http.Response> patch(
    String endpoint, {
    required dynamic body,
    Map<String, String>? headers,
  }) async {
    return _makeRequest(() async {
      final token = await storage.read(key: 'access_token');
      final response = await http.patch(
        Uri.parse('$baseUrl$endpoint'),
        headers: _buildHeaders(token, headers),
        body: jsonEncode(body),
      );
      return response;
    });
  }

  /// Maneja la request con retry automático si el token expira
  static Future<http.Response> _makeRequest(Future<http.Response> Function() request) async {
    http.Response response = await request();

    // Si es 401, intentar refrescar el token
    if (response.statusCode == 401) {
      final refreshed = await _refreshToken();
      
      if (refreshed) {
        // Reintentar la petición original con el nuevo token
        response = await request();
      } else {
        // Si no se pudo refrescar, limpiar storage (logout)
        await storage.deleteAll();
        throw Exception('Session expired. Please login again.');
      }
    }

    return response;
  }

  /// Construye los headers con el token
  static Map<String, String> _buildHeaders(String? token, Map<String, String>? customHeaders) {
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }

    if (customHeaders != null) {
      headers.addAll(customHeaders);
    }

    return headers;
  }

  /// Refresca el token de acceso
  static Future<bool> _refreshToken() async {
    // Evitar múltiples refresh simultáneos
    if (_isRefreshing) {
      // Esperar a que termine el refresh en curso
      await Future.delayed(const Duration(milliseconds: 100));
      return _isRefreshing == false;
    }

    _isRefreshing = true;

    try {
      final refreshToken = await storage.read(key: 'refresh_token');
      
      if (refreshToken == null) {
        return false;
      }

      final response = await http.post(
        Uri.parse('$baseUrl/auth/refresh'),
        headers: {
          'Authorization': 'Bearer $refreshToken',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final newAccessToken = data['data']['access_token'];
        await storage.write(key: 'access_token', value: newAccessToken);
        
        _isRefreshing = false;
        return true;
      }
      
      _isRefreshing = false;
      return false;
    } catch (e) {
      _isRefreshing = false;
      return false;
    }
  }

  /// Helper para parsear respuestas JSON
  static dynamic  parseResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    } else {
      
      throw ApiException(
        statusCode: response.statusCode,
        message: _extractErrorMessage(response),
      );
    }
  }

  static String _extractErrorMessage(http.Response response) {
    try {
      final data = jsonDecode(response.body);
      return data['message'] ?? 'Error desconocido';
    } catch (e) {
      return 'Error en la comunicación con el servidor';
    }
  }
}

/// Excepción personalizada para errores de API
class ApiException implements Exception {
  final int statusCode;
  final String message;

  ApiException({required this.statusCode, required this.message});

  @override
  String toString() => 'ApiException($statusCode): $message';
}