
class Address {
  final int? id;
  final String addressText;
  final double? latitude;
  final double? longitude;
  final String type;
  final int order;

  Address({
    this.id,
    required this.addressText,
    this.latitude,
    this.longitude,
    required this.type,
    required this.order,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      id: json['id'],
      addressText: json['address_text'],
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
      type: json['type'],
      order: json['order'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'address_text': addressText,
      'latitude': latitude,
      'longitude': longitude,
      'type': type,
      'order': order,
    };
  }

  bool get isPickup => type == 'pickup';
  bool get isDelivery => type == 'delivery';
}