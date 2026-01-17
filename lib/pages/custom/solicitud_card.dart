import 'package:flutter/material.dart';
import 'package:kave_for_drivers/models/custom_trip.dart';
import 'package:kave_for_drivers/providers/custom_trip_provider.dart';
import 'package:kave_for_drivers/providers/user_provider.dart';
import 'package:provider/provider.dart';

class SolicitudCard extends StatefulWidget {
  final CustomTrip item;
  const SolicitudCard({super.key, required this.item});

  @override
  State<SolicitudCard> createState() => _SolicitudCardState();
}

class _SolicitudCardState extends State<SolicitudCard> {
  @override
  Widget build(BuildContext context) {
    final customTripProvider = Provider.of<CustomTripProvider>(context);
    final userProvider = Provider.of<UserProvider>(context);

    final user = userProvider.user;
    return Container(
      width: 280,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.amber.shade50,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // ClipRRect(
              //   borderRadius: BorderRadius.circular(12),
              //   child: Image.network(
              //     item['imagen']!,
              //     height: 60,
              //     width: 60,
              //     fit: BoxFit.cover,
              //   ),
              // ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'origen → destino',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      "\$ 20.000",
                      style: const TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            widget.item.notes!,
            style: const TextStyle(fontSize: 13, color: Colors.black54),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              OutlinedButton(
                onPressed: () {
                  customTripProvider.rejectTrip(
                    id: widget.item.id,
                    driverId: user!.id,
                  );
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.redAccent,
                  side: const BorderSide(color: Colors.redAccent),
                ),
                child: const Text('Rechazar'),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () {
                  customTripProvider.acceptTrip(id: widget.item.id, driverId:user!.id, vehicleId: user.vehicleInfo!.id );
                  setState(() {});
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.black,
                ),
                child: const Text('Aceptar'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
