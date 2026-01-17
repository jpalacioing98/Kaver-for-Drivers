// lib/services/package_service.dart

import 'package:kave_for_drivers/services/api_client_service.dart';

class PackageService {
  /// Crear un nuevo paquete (generalmente usado por clientes, no conductores)
  /// Pero lo incluyo por si lo necesitas
  static Future<Map<String, dynamic>> createPackage({
    required String packageDescription,
    required Map<String, dynamic> pickupAddress,
    required Map<String, dynamic> deliveryAddress,
    String? driverId,
    String? vehicleId,
    double? price,
    String? notes,
    String? departureTime,
    String? arrivalTime,
    double? weight,
    String? dimensions,
  }) async {
    try {
      final response = await ApiClient.post(
        '/parcels/',
        body: {
          'package_description': packageDescription,
          'pickup_address': pickupAddress,
          'delivery_address': deliveryAddress,
          if (driverId != null) 'driver_id': driverId,
          if (vehicleId != null) 'vehicle_id': vehicleId,
          if (price != null) 'price': price,
          if (notes != null) 'notes': notes,
          if (departureTime != null) 'departure_time': departureTime,
          if (arrivalTime != null) 'arrival_time': arrivalTime,
          if (weight != null) 'weight': weight,
          if (dimensions != null) 'dimensions': dimensions,
        },
      );

      final data = ApiClient.parseResponse(response);
      return {
        'success': true,
        'package': data['package_trip'],
        'message': data['message'],
      };
    } on ApiException catch (e) {
      return {'success': false, 'message': e.message};
    } catch (e) {
      return {'success': false, 'message': 'Error al crear el paquete'};
    }
  }

  /// Obtener el estado de un paquete específico
  static Future<Map<String, dynamic>> getPackageStatus(int packageId) async {
    try {
      final response = await ApiClient.get('/parcels/$packageId/status');
      final data = ApiClient.parseResponse(response);

      return {
        'success': true,
        'id': data['id'],
        'status': data['status'],
        'description': data['description'],
      };
    } on ApiException catch (e) {
      return {'success': false, 'message': e.message};
    } catch (e) {
      return {
        'success': false,
        'message': 'Error al obtener el estado del paquete',
      };
    }
  }

  /// Obtener todos los paquetes disponibles (sin asignar)
  static Future<Map<String, dynamic>> getAvailablePackages() async {
    try {
      final response = await ApiClient.get('/parcels/available');

      final data = ApiClient.parseResponse(response);
      
      // La respuesta es directamente un array de paquetes
      return {
        'success': true,
        'packages': data, // data ya es la lista de paquetes
      };
    } on ApiException catch (e) {
      return {'success': false, 'message': e.message};
    } catch (e) {
      return {
        'success': false,
        'message': 'Error al cargar paquetes disponibles',
      };
    }
  }

  /// Obtener paquetes asignados a un conductor específico
  static Future<Map<String, dynamic>> getDriverPackages(int driverId) async {
    try {
      final response = await ApiClient.get('/parcels/driver/$driverId');
      final data = ApiClient.parseResponse(response);

      // La respuesta es directamente un array de paquetes
      return {
        'success': true,
        'packages': data['pending'],
        'history': data['history'], // data ya es la lista de paquetes
      };
    } on ApiException catch (e) {
      return {'success': false, 'message': e.message};
    } catch (e) {
      return {'success': false, 'message': 'Error al cargar mis paquetes'};
    }
  }

  /// Aceptar un paquete como conductor
  static Future<Map<String, dynamic>> acceptPackage({
    required int packageId,
    required int driverId,
    required int vehicleId,
  }) async {
    try {
      final response = await ApiClient.post(
        '/parcels/driver/$packageId/request',
        body: {
          'action': 'accept',
          'driver_id': driverId,
          'vehicle_id': vehicleId,
        },
      );

      final data = ApiClient.parseResponse(response);
      return {
        'success': true,
        'package': data['package_trip'],
        'message': data['message'],
      };
    } on ApiException catch (e) {
      return {'success': false, 'message': e.message};
    } catch (e) {
      return {'success': false, 'message': 'Error al aceptar el paquete'};
    }
  }

  /// Cancelar un paquete pendiente
  static Future<Map<String, dynamic>> cancelPackeges(int packageId) async{
    try {
      final response = await ApiClient.put('/parcels/$packageId/cancel', body: {});
      final data = ApiClient.parseResponse(response);

      return {
        'success': true,
        'message':data['message']
      };
    } on ApiException catch (e) {
      return {'success': false, 'message': e.message};
    } catch (e) {
      return {
        'success': false,
        'message': 'Error al obtener el estado del paquete',
      };
    }
  }
}
