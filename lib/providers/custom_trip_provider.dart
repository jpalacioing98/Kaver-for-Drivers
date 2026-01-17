import 'package:flutter/material.dart';
import '../services/custom_trip_service.dart';
import '../models/custom_trip.dart';

import 'package:shared_preferences/shared_preferences.dart';

class CustomTripProvider extends ChangeNotifier {
  List<CustomTrip> _availableTrips = [];
  List<CustomTrip> _myTrips = [];
  List<CustomTrip> _historyTrips = [];
  List<int> _rejectTrips = [];
  bool _isLoading = false;
  String? _error;

  List<CustomTrip> get availableTrips => _availableTrips;
  List<CustomTrip> get myTrips => _myTrips;
  List<CustomTrip> get historyTrips => _historyTrips;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Inicializar provider y cargar rechazados
  Future<void> init() async {
    await _loadRejectedFromStorage();
  }

  /// Cargar rechazados desde local storage
  Future<void> _loadRejectedFromStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final ids = prefs.getStringList('rejected_trips') ?? [];
    _rejectTrips =
        ids.map((e) => int.tryParse(e) ?? 0).where((id) => id != 0).toList();
    notifyListeners();
  }

  /// Guardar rechazados en local storage
  Future<void> _saveRejectedToStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final ids = _rejectTrips.map((e) => e.toString()).toList();
    await prefs.setStringList('rejected_trips', ids);
  }

  /// Cargar paquetes disponibles
  /// Nota: el endpoint para "available custom trips" no está implementado en el
  /// servicio. Aquí intentamos leer un driverId de SharedPreferences y si está
  /// presente usamos el endpoint de driver para poblar mis viajes; de lo
  /// contrario dejamos la lista vacía.
  Future<void> loadAvailableCustomTrip() async {
    /// Cargar paquetes disponibles

    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await CustomTripService.getAvailableCustomTrips();

    if (result['success']) {
      final allPackages =
          (result['packages']['trips'] as List)
              .map((json) => CustomTrip.fromJson(json))
              .toList();

      // 🔹 Limpiar _rejectPackages de IDs que ya no existen en la lista de backend
      final allIds = allPackages.map((p) => p.id).toSet();
      _rejectTrips.removeWhere((id) => !allIds.contains(id));

      // 🔹 Filtrar paquetes disponibles que no estén rechazados
      _availableTrips =
          allPackages.where((pkg) => !_rejectTrips.contains(pkg.id)).toList();

      // 🔹 Actualizar local storage
      await _saveRejectedToStorage();
    } else {
      _error = result['message'];
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Cargar viajes del conductor
  Future<void> loadMyTrip(int driverId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await CustomTripService.getDriverCustomTrips(driverId);

    if (result['success']) {
      _myTrips = (result['pending'] as List<CustomTrip>);
      _historyTrips = (result['history'] as List<CustomTrip>);
    } else {
      _error = result['message'];
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Aceptar un viaje (no soportado en CustomTripService actualmente)
  Future<bool> acceptTrip({
    required int id,
    required int driverId,
    required int vehicleId,
  }) async {
    final result = await CustomTripService.acceptTrip(
      id: id,
      driverId: driverId,
      vehicleId: vehicleId,
    );

    if (result['success']) {
      await Future.wait([loadAvailableCustomTrip(), loadMyTrip(driverId)]);
      return true;
    } else {
      _error = result['message'];
      notifyListeners();
      return false;
    }
  }

  /// Rechazar un viaje (local)
  Future<bool> rejectTrip({required int id, required int driverId}) async {
    // 🔹 Agregar a la lista de rechazados si no existe
    if (!_rejectTrips.contains(id)) {
      _rejectTrips.add(id);
      await _saveRejectedToStorage();
    }

    // 🔹 Recargar listas (y eliminar de disponibles)
    await Future.wait([loadAvailableCustomTrip(), loadMyTrip(driverId)]);

    notifyListeners();
    return true;
  }

  /// Cancelar viaje
  Future<Map<String, dynamic>?> cancelTrip(int tripId) async {
    final result = await CustomTripService.cancelCustomTrip(tripId);
    print(result);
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

  /// 🔹 Borrar lista de viajes rechazados del almacenamiento y memoria
  Future<void> clearRejectedPackages() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('rejected_trips');
    _rejectTrips.clear();
    notifyListeners();
  }
}
