import 'package:kave_for_drivers/models/vehicle_info.dart';

class UserModel {
  final int id;
  final String email;
  final String fullName;
  final String? licenseNumber;
  final String phone;
  final String role;
  final String status;
  final bool isActive;
  final bool isVerified;
  final double rating;
  final int totalTrips;
  final DateTime createdAt;
  final DateTime? lastLogin;
  final VehicleInfo? vehicleInfo;

  UserModel({
    required this.id,
    required this.email,
    required this.fullName,
    this.licenseNumber,
    required this.phone,
    required this.role,
    required this.status,
    required this.isActive,
    required this.isVerified,
    required this.rating,
    required this.totalTrips,
    required this.createdAt,
    this.lastLogin,
    this.vehicleInfo,
  });

  /// 🔹 Crea una instancia desde JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["id"],
      email: json["email"],
      fullName: json["full_name"],
      licenseNumber: json["license_number"],
      phone: json["phone"],
      role: json["role"],
      status: json["status"],
      isActive: json["is_active"],
      isVerified: json["is_verified"],
      rating: (json["rating"] ?? 0).toDouble(),
      totalTrips: json["total_trips"] ?? 0,
      createdAt: DateTime.parse(json["created_at"]),
      lastLogin:
          json["last_login"] != null ? DateTime.parse(json["last_login"]) : null,
      vehicleInfo: json["vehicle"] != null
          ? VehicleInfo.fromJson(json["vehicle"])
          : null,
    );
  }

  /// 🔹 Convierte el modelo a JSON
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "email": email,
      "full_name": fullName,
      "license_number": licenseNumber,
      "phone": phone,
      "role": role,
      "status":status,
      "is_active": isActive,
      "is_verified": isVerified,
      "rating": rating,
      "total_trips": totalTrips,
      "created_at": createdAt.toIso8601String(),
      "last_login": lastLogin?.toIso8601String(),
      "vehicle_info": vehicleInfo?.toJson(),
    };
  }
}

