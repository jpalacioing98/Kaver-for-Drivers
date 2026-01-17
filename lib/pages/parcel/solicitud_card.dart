import 'package:flutter/material.dart';
import 'package:kave_for_drivers/models/package_trip.dart';
import 'package:kave_for_drivers/providers/package_provider.dart';
import 'package:kave_for_drivers/providers/user_provider.dart';
import 'package:provider/provider.dart';

class SolicitudCard extends StatefulWidget {

  final PackageTrip package;
  const SolicitudCard({super.key, required this.package, 

  });

  @override
  State<SolicitudCard> createState() => _SolicitudCardState();
}

class _SolicitudCardState extends State<SolicitudCard> {
  @override
  Widget build(BuildContext context) {

    final userProvider = Provider.of<UserProvider>(context);
    final packageProvider = Provider.of<PackageProvider>(context);
    final user = userProvider.user;

    return Container(
      width: 250,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.package.status,
                style: const TextStyle(
                  color: Colors.orange,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
              Text(
                widget.package.id.toString(),
                style: const TextStyle(
                  color: Colors.orange,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            widget.package.title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 4),
          Text(
            'Desde: ${widget.package.pickupAddress!.addressText}\nHasta: ${widget.package.deliveryAddress!.addressText}',
            style: const TextStyle(fontSize: 13, color: Colors.black54),
          ),
          const SizedBox(height: 10),
          // ClipRRect(
          //   borderRadius: BorderRadius.circular(12),
          //   child: Image.network(
          //     widget.imagen,
          //     height: 80,
          //     width: double.infinity,
          //     fit: BoxFit.cover,
          //   ),
          // ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    packageProvider.rejectPackage(packageId: widget.package.id, driverId: user!.id);
                  },
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Rechazar'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    packageProvider.acceptPackage(packageId: widget.package.id, driverId: user!.id, vehicleId: user.vehicleInfo!.id);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Aceptar'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
