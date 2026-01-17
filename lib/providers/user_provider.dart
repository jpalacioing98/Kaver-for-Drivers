import 'package:flutter/material.dart';
import 'package:kave_for_drivers/pages/login/init_screem.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class UserProvider extends ChangeNotifier {
  UserModel? _user;
  bool _isAuthenticated = false;

  UserModel? get user => _user;
  bool get isAuthenticated => _isAuthenticated;

  /// 🔹 Carga usuario guardado (por ejemplo desde SharedPreferences)
  Future<void> loadUserFromStorage() async {
    final storedUser = await AuthService.getUser();
    if (storedUser != null) {
      _user = UserModel.fromJson(storedUser);
      _isAuthenticated = true;
    } else {
      _isAuthenticated = false;
      _user = null;
    }
    notifyListeners();
  }

  /// 🔹 Iniciar sesión
  Future<bool> login(String email, String password) async {
    final response = await AuthService.login(email, password);
    if (response['success'] && response['user'] != null) {
      _user = UserModel.fromJson(response['user']);
      _isAuthenticated = true;
      notifyListeners();
      return true;
    } else {
      _isAuthenticated = false;
      _user = null;
      notifyListeners();
      return false;
    }
  }

  /// 🔹 Cerrar sesión
  Future<void> logout(BuildContext context) async {
    await AuthService.logout();
    _isAuthenticated = false;
    _user = null;
    notifyListeners();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) =>  ImageAnimationWidget()),
    );
  }

  /// 🔹 Actualizar usuario (por ejemplo al editar perfil)
  void updateUser(UserModel updatedUser) {
    _user = updatedUser;
    notifyListeners();
  }
  Future<void> refreshToken()async {
    await AuthService.refreshToken();
  }

  /// 🔹 Validar token almacenado
  Future<void> validate()async {
    final isInvalid = await AuthService.validateToken();
    print('isInvalid token: $isInvalid');
    if (isInvalid) {
      _isAuthenticated = false;
      _user = null;
      await refreshToken();
      notifyListeners();
    }
  }

}
