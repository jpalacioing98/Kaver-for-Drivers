import 'package:flutter/material.dart';
import 'package:kave_for_drivers/Components/elevated_text.dart';
import 'package:kave_for_drivers/pages/custom/pending_item.dart';

import 'package:kave_for_drivers/providers/custom_trip_provider.dart';

import 'package:provider/provider.dart';

class SeccionPendientes extends StatefulWidget {
  const SeccionPendientes({super.key});

  @override
  State<SeccionPendientes> createState() => _SeccionPendientesState();
}

class _SeccionPendientesState extends State<SeccionPendientes> {
  @override
  Widget build(BuildContext context) {
    // Cambia este valor según tus datos dinámicos
    final customTripProvider = Provider.of<CustomTripProvider>(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ElevatedText(text: "Pendientes"),
        const SizedBox(height: 12),
        Container(
          height:
              customTripProvider.myTrips.length == 1
                  ? 140
                  : customTripProvider.myTrips.length > 2
                  ? 290
                  : 260,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.15),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child:
              customTripProvider.myTrips.isEmpty
                  ? const Center(
                    child: Text(
                      'No hay encomiendas pendientes disponibles',
                      style: TextStyle(color: Colors.black54, fontSize: 15),
                    ),
                  )
                  : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: customTripProvider.myTrips.length,
                    itemBuilder: (context, index) {
                      final p = customTripProvider.myTrips[index];
                      return PendingItem(item: p);
                    },
                  ),
        ),
      ],
    );
  }
}
