
import 'package:kave_for_drivers/models/enums.dart';
import 'package:kave_for_drivers/models/trip_address.dart';

class CustomTrip {
  final int id;
  final CustomTripType customTripType;
  final TripStatus status;
  final int? driverId;
  final int? vehicleId;
  final double? price;
  final String? notes;
  final DateTime? createdAt;
  final DateTime? departureTime;
  final DateTime? arrivalTime;
  final int passengerCount;
  final List<TripAddress> addresses;

  // OneWay fields
  final bool? allowSharedRide;
  final bool? isReserved;

  // Round fields
  final bool? requiresWait;
  final int? waitTimeMinutes;

  // Tour fields
  final bool? includesDriverExpenses;
  final int? rentalDays;
  final double? dailyRate;

  CustomTrip({
    required this.id,
    required this.customTripType,
    required this.status,
    this.driverId,
    this.vehicleId,
    this.price,
    this.notes,
    this.createdAt,
    this.departureTime,
    this.arrivalTime,
    required this.passengerCount,
    required this.addresses,
    this.allowSharedRide,
    this.isReserved,
    this.requiresWait,
    this.waitTimeMinutes,
    this.includesDriverExpenses,
    this.rentalDays,
    this.dailyRate,
  });

  factory CustomTrip.fromJson(Map<String, dynamic> json) {
    return CustomTrip(
      id: json['id'],
      customTripType: _parseCustomTripType(json['custom_trip_type']),
      status: _parseTripStatus(json['status']),
      driverId: json['driver_id'],
      vehicleId: json['vehicle_id'],
      price: json['price']?.toDouble(),
      notes: json['notes'],
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
      departureTime: json['departure_time'] != null ? DateTime.parse(json['departure_time']) : null,
      arrivalTime: json['arrival_time'] != null ? DateTime.parse(json['arrival_time']) : null,
      passengerCount: json['passenger_count'],
      addresses: (json['trip_addresses'] as List?)
              ?.map((addr) => TripAddress.fromJson(addr['address']))
              .toList() ??
          [],
      allowSharedRide: json['allow_shared_ride'],
      isReserved: json['is_reserved'],
      requiresWait: json['requires_wait'],
      waitTimeMinutes: json['wait_time_minutes'],
      includesDriverExpenses: json['includes_driver_expenses'],
      rentalDays: json['rental_days'],
      dailyRate: json['daily_rate']?.toDouble(),
    );
  }

  static CustomTripType _parseCustomTripType(String type) {
    switch (type) {
      case 'one_way':
        return CustomTripType.oneWay;
      case 'round':
        return CustomTripType.round;
      case 'tour':
        return CustomTripType.tour;
      default:
        return CustomTripType.oneWay;
    }
  }

  static TripStatus _parseTripStatus(String status) {
    switch (status) {
      case 'pending':
        return TripStatus.pending;
      case 'available':
        return TripStatus.available;
      case 'in_progress':
        return TripStatus.inProgress;
      case 'finished':
        return TripStatus.finished;
      case 'cancelled':
        return TripStatus.cancelled;
      default:
        return TripStatus.pending;
    }
  }

  double? get totalPrice {
    if (customTripType == CustomTripType.tour && dailyRate != null && rentalDays != null) {
      return dailyRate! * rentalDays!;
    }
    return price;
  }
}