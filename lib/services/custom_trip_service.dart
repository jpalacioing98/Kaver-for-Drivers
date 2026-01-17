import 'package:kave_for_drivers/models/custom_trip.dart';
import 'package:kave_for_drivers/services/api_client_service.dart';

class CustomTripService {
  // Base endpoint assumption — si tu API usa otro path, indícamelo y lo adapto.
  static const String _base = '/custom-trips';

  static Future<Map<String, dynamic>> getAvailableCustomTrips() async {
    try {
      final response = await ApiClient.get('$_base?status=Disponible');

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

  /// Obtener viajes personalizados relacionados con un conductor.
  /// Intentaremos mapear listas a `CustomTrip` cuando sea posible.
  static Future<Map<String, dynamic>> getDriverCustomTrips(int driverId) async {
    try {
      final response = await ApiClient.get('$_base/driver/$driverId');
      final data = ApiClient.parseResponse(response);

      print(data);
      // data puede ser lista o un mapa con keys como 'pending'/'history'
      List<CustomTrip> parseList(dynamic items) {
        if (items is List) {
          return items.map((e) => CustomTrip.fromJson(e as Map<String, dynamic>)).toList();
        }
        return [];
      }

      return {
        'success': true,
        'pending': data['pending'] != null ? parseList(data['pending']) : parseList(data),
        'history': data['history'] != null ? parseList(data['history']) : <CustomTrip>[],
      };
    } on ApiException catch (e) {
      return {'success': false, 'message': e.message};
    } catch (e) {
      return {'success': false, 'message': 'Error al obtener viajes del conductor'};
    }
  }

  /// Cancelar un viaje personalizado
  static Future<Map<String, dynamic>> cancelCustomTrip(int tripId) async {
    try {
      final response = await ApiClient.put('$_base/$tripId/driver-cancel', body: {});
      final data = ApiClient.parseResponse(response);

      print(data);
      return {'success': true, 'message': data['message']};
    } on ApiException catch (e) {
      return {'success': false, 'message': e.message};
    } catch (e) {
      return {'success': false, 'message': 'Error al cancelar el viaje'};
    }
  }

  static Future<Map<String, dynamic>> acceptTrip({
    required int id,
    required int driverId,
    required int vehicleId,
  }) async {
    try {
      final response = await ApiClient.post(
        '$_base/driver/$id/request',
        body: {
          'action': 'accept',
          'driver_id': driverId,
          'vehicle_id': vehicleId,
        },
      );

      final data = ApiClient.parseResponse(response);
      return {
        'success': true,
        'trip': data['trips'],
        'message': data['message'],
      };
    } on ApiException catch (e) {
      return {'success': false, 'message': e.message};
    } catch (e) {
      return {'success': false, 'message': 'Error al aceptar el paquete'};
    }
  }

}
