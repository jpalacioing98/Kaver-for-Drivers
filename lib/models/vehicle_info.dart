/// 🔹 Modelo anidado para la información del vehículo
class VehicleInfo {
  final int id;
  final String make;
  final String model;
  final String plate;
  final String color;
  final int year;
  final int driverId;
  final int seats;

  VehicleInfo({
    required this.id,
    required this.make,
    required this.model,
    required this.plate,
    required this.color,
    required this.year,
    required this.driverId,
    required this.seats,
  });

  factory VehicleInfo.fromJson(Map<String, dynamic> json) {
    return VehicleInfo(
      make: json["make"],
      model: json["model"],
      plate: json["plate"],
      color: json["color"],
      year: json["year"],
      driverId: json["driver_id"],
      seats: json["seats"], id:  json["id"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "make": make,
      "model": model,
      "plate": plate,
      "color": color,
      "year": year,
      "driver_id": driverId,
      "seats": seats,
      "id":id
    };
  }
}
