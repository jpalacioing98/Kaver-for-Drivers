import 'package:flutter/material.dart';
import '../services/package_service.dart';
import '../models/package_trip.dart';

import 'package:shared_preferences/shared_preferences.dart';

class PackageProvider extends ChangeNotifier {
  List<PackageTrip> _availablePackages = [];
  List<PackageTrip> _myPackages = [];
  List<PackageTrip> _historyPackages = [];
  List<int> _rejectPackages = [];
  bool _isLoading = false;
  String? _error;

  List<PackageTrip> get availablePackages => _availablePackages;
  List<PackageTrip> get myPackages => _myPackages;
  List<PackageTrip> get historyPackages => _historyPackages;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Inicializar provider y cargar rechazados
  Future<void> init() async {
    await _loadRejectedFromStorage();
  }

  /// Cargar rechazados desde local storage
  Future<void> _loadRejectedFromStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final ids = prefs.getStringList('rejected_packages') ?? [];
    _rejectPackages =
        ids.map((e) => int.tryParse(e) ?? 0).where((id) => id != 0).toList();
    notifyListeners();
  }

  /// Guardar rechazados en local storage
  Future<void> _saveRejectedToStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final ids = _rejectPackages.map((e) => e.toString()).toList();
    await prefs.setStringList('rejected_packages', ids);
  }

  /// Cargar paquetes disponibles
  Future<void> loadAvailablePackages() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await PackageService.getAvailablePackages();
   
    if (result['success']) {
      final allPackages =
          (result['packages'] as List)
              .map((json) => PackageTrip.fromJson(json))
              .toList();

      // 🔹 Limpiar _rejectPackages de IDs que ya no existen en la lista de backend
      final allIds = allPackages.map((p) => p.id).toSet();
      _rejectPackages.removeWhere((id) => !allIds.contains(id));

      // 🔹 Filtrar paquetes disponibles que no estén rechazados
      _availablePackages =
          allPackages
              .where((pkg) => !_rejectPackages.contains(pkg.id))
              .toList();

      // 🔹 Actualizar local storage
      await _saveRejectedToStorage();
    } else {
      _error = result['message'];
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Cargar paquetes del conductor
  Future<void> loadMyPackages(int driverId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await PackageService.getDriverPackages(driverId);

    if (result['success']) {
      _myPackages =
          (result['packages'] as List)
              .map((json) => PackageTrip.fromJson(json))
              .toList();
      _historyPackages =
          (result['history'] as List)
              .map((json) => PackageTrip.fromJson(json))
              .toList();
    } else {
      _error = result['message'];
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Aceptar un paquete
  Future<bool> acceptPackage({
    required int packageId,
    required int driverId,
    required int vehicleId,
  }) async {
    final result = await PackageService.acceptPackage(
      packageId: packageId,
      driverId: driverId,
      vehicleId: vehicleId,
    );

    if (result['success']) {
      await Future.wait([loadAvailablePackages(), loadMyPackages(driverId)]);
      return true;
    } else {
      _error = result['message'];
      notifyListeners();
      return false;
    }
  }

  /// Rechazar un paquete
  Future<bool> rejectPackage({
    required int packageId,
    required int driverId,
  }) async {
    // 🔹 Agregar a la lista de rechazados si no existe
    if (!_rejectPackages.contains(packageId)) {
      _rejectPackages.add(packageId);
      await _saveRejectedToStorage();
    }

    // 🔹 Recargar listas (y eliminar de disponibles)
    await Future.wait([loadAvailablePackages(), loadMyPackages(driverId)]);

    notifyListeners();
    return true;
  }

  /// Obtener estado de un paquete específico
  Future<Map<String, dynamic>?> getPackageStatus(int packageId) async {
    final result = await PackageService.getPackageStatus(packageId);

    if (result['success']) {
      return {
        'id': result['id'],
        'status': result['status'],
        'description': result['description'],
      };
    } else {
      _error = result['message'];
      notifyListeners();
      return null;
    }
  }

  /// Cancelar paquete
  Future<Map<String, dynamic>?> cancelPackage(int packageId) async {
    final result = await PackageService.cancelPackeges(packageId);

    if (result['success']) {
      return {'message': result['message']};
    } else {
      _error = result['message'];
      notifyListeners();
      return null;
    }
  }

  /// Limpiar error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  /// 🔹 Borrar lista de paquetes rechazados del almacenamiento y memoria
  Future<void> clearRejectedPackages() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('rejected_packages');
    _rejectPackages.clear();
    notifyListeners();
  }
}
