
import 'package:kave_for_drivers/models/enums.dart';

class TripAddress {
  final int id;
  final String addressText;
  final double? latitude;
  final double? longitude;
  final AddressType type;
  final int order;

  TripAddress({
    required this.id,
    required this.addressText,
    this.latitude,
    this.longitude,
    required this.type,
    required this.order,
  });

  factory TripAddress.fromJson(Map<String, dynamic> json) {
    return TripAddress(
      id: json['id'],
      addressText: json['address_text'],
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
      type: _parseAddressType(json['type']),
      order: json['order'],
    );
  }

  static AddressType _parseAddressType(String type) {
    switch (type) {
      case 'pickup':
        return AddressType.pickup;
      case 'delivery':
        return AddressType.delivery;
      case 'waypoint':
        return AddressType.waypoint;
      default:
        return AddressType.waypoint;
    }
  }
}
