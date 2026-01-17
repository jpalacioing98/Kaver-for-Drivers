// lib/services/auth_service.dart
import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:kave_for_drivers/services/api_client_service.dart';


class AuthService {
  static const storage = FlutterSecureStorage();

  /// Login del usuario
  static Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await ApiClient.post(
        '/auth/login', // Corregí el typo 'auht' -> 'auth'
        body: {'email': email, 'password': password},
      );

      final data = ApiClient.parseResponse(response);

      if (data['success'] == true) {
        final accessToken = data['data']['access_token'];
        final refreshToken = data['data']['refresh_token'];
        final user = data['data']['user'];

        // Guardar en almacenamiento seguro
        await storage.write(key: 'access_token', value: accessToken);
        await storage.write(key: 'refresh_token', value: refreshToken);
        await storage.write(key: 'user', value: jsonEncode(user));

        return {'success': true, 'user': user};
      } else {
        return {'success': false, 'message': data['message'] ?? 'Error de login'};
      }
    } on ApiException catch (e) {
      return {'success': false, 'message': e.message};
    } catch (e) {
      return {'success': false, 'message': 'Error de conexión. Verifica tu internet.'};
    }
  }

  /// Registro de nuevo usuario
  static Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      final response = await ApiClient.post(
        '/auth/register',
        body: {
          'name': name,
          'email': email,
          'password': password,
          'phone': phone,
        },
      );

      final data = ApiClient.parseResponse(response);
      return {'success': true, 'data': data};
    } on ApiException catch (e) {
      return {'success': false, 'message': e.message};
    } catch (e) {
      return {'success': false, 'message': 'Error de conexión'};
    }
  }

  /// Logout del usuario
  static Future<void> logout() async {
    try {
      // Opcional: notificar al backend del logout
      await storage.deleteAll();
      
    } catch (e) {
      // Ignorar errores en logout del servidor
    } 
  }

  /// Obtener token de acceso
  static Future<String?> getAccessToken() async =>
      await storage.read(key: 'access_token');

  /// Obtener token de refresco
  static Future<String?> getRefreshToken() async =>
      await storage.read(key: 'refresh_token');

  /// Obtener datos del usuario
  static Future<Map<String, dynamic>?> getUser() async {
    final jsonUser = await storage.read(key: 'user');
    return jsonUser != null ? jsonDecode(jsonUser) : null;
  }

  /// Verificar si el usuario está autenticado
  static Future<bool> isAuthenticated() async {
    final token = await getAccessToken();
    return token != null && token.isNotEmpty;
  }

  /// Actualizar información del usuario en storage
  static Future<void> updateUser(Map<String, dynamic> user) async {
    await storage.write(key: 'user', value: jsonEncode(user));
  }

  /// Verifica si el token de acceso es válido llamando GET '/auth/validate'.
  static Future<bool> validateToken() async {
    try {
      final token = await getAccessToken();
      if (token == null || token.isEmpty) return false;

      final response = await ApiClient.get(
        '/auth/validate',
        headers: {'Authorization': 'Bearer $token'},
      );

      final data = ApiClient.parseResponse(response);
      return data['is_expire'] == true;
    } catch (_) {
      return false;
    }
  }
  
  /// Devuelve true si el token es válido o fue refrescado correctamente.
  static Future<bool> refreshToken() async {
    try {
      
      final refreshToken = await getRefreshToken();
      print('Current refresh token: $refreshToken');
      if (refreshToken == null || refreshToken.isEmpty) {
        await logout();
        return false;
      }

      final refreshResp = await ApiClient.post(
        '/auth/refresh',
        body: {'refresh_token': refreshToken},
      );

      final refreshData = ApiClient.parseResponse(refreshResp);

      print(refreshData);
      if (refreshData['success'] == true) {
        final newAccess = refreshData['data']['access_token'];
        final newRefresh = refreshData['data']['refresh_token'];

        if (newAccess != null && newAccess is String) {
          await storage.write(key: 'access_token', value: newAccess);
        }
        if (newRefresh != null && newRefresh is String) {
          await storage.write(key: 'refresh_token', value: newRefresh);
        }
        return true;
      } else {
        await logout();
        return false;
      }
    } on ApiException catch (_) {
      await logout();
      return false;
    } catch (_) {
      return false;
    }
  }


}