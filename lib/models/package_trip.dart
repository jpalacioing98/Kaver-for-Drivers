import 'package:kave_for_drivers/models/address.dart';

class PackageTrip {
  final int id;
  final String tripType;
  final String status;
  final int? driverId;
  final int? vehicleId;
  final double? price;
  final String? notes;
  final DateTime? departureTime;
  final DateTime? arrivalTime;
  final String title;
  final String packageDescription;
  final double? weight;
  final String? dimensions;
  final Address? pickupAddress;
  final Address? deliveryAddress;
  final DateTime createdAt;

  PackageTrip({
    required this.id,
    required this.tripType,
    required this.status,
    this.driverId,
    this.vehicleId,
    this.price,
    this.notes,
    this.departureTime,
    this.arrivalTime,
    required this.title,
    required this.packageDescription,
    this.weight,
    this.dimensions,
    this.pickupAddress,
    this.deliveryAddress,
    required this.createdAt,
  });

  factory PackageTrip.fromJson(Map<String, dynamic> json) {
    return PackageTrip(
      id: json['id'],
      title: json['package_description'],
      tripType: json['trip_type'] ?? 'package',
      status: json['status'],
      driverId: json['driver_id'],
      vehicleId: json['vehicle_id'],
      price: json['price']?.toDouble(),
      notes: json['notes'],
      departureTime:
          json['departure_time'] != null
              ? DateTime.parse(json['departure_time'])
              : null,
      arrivalTime:
          json['arrival_time'] != null
              ? DateTime.parse(json['arrival_time'])
              : null,
      packageDescription: json['package_description'],
      weight: json['weight']?.toDouble(),
      dimensions: json['dimensions'],
      pickupAddress:
          json['pickup_address'] != null
              ? Address.fromJson(json['pickup_address'])
              : null,
      deliveryAddress:
          json['delivery_address'] != null
              ? Address.fromJson(json['delivery_address'])
              : null,
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'trip_type': tripType,
      'status': status,
      'driver_id': driverId,
      'vehicle_id': vehicleId,
      'price': price,
      'notes': notes,
      'departure_time': departureTime?.toIso8601String(),
      'arrival_time': arrivalTime?.toIso8601String(),
      'title': title,
      'package_description': packageDescription,
      'weight': weight,
      'dimensions': dimensions,
      'pickup_address': pickupAddress?.toJson(),
      'delivery_address': deliveryAddress?.toJson(),
      'created_at': createdAt.toIso8601String(),
    };
  }

  // Helpers para estado
  bool get isAvailable => status == 'available';
  bool get isPending => status == 'pending';
  bool get isInProgress => status == 'in_progress';
  bool get isCompleted => status == 'completed';
  bool get isCancelled => status == 'cancelled';
}
