import 'package:flutter/material.dart';

import 'package:kave_for_drivers/pages/custom/seccion_historial.dart';
import 'package:kave_for_drivers/pages/custom/seccion_pendientes.dart';
import 'package:kave_for_drivers/pages/custom/seccion_solicitudes.dart';
import 'package:kave_for_drivers/providers/custom_trip_provider.dart';
import 'package:kave_for_drivers/providers/user_provider.dart';
import 'package:provider/provider.dart';

class CustomTripPage extends StatefulWidget {
  const CustomTripPage({super.key});

  @override
  State<CustomTripPage> createState() => _CustomTripPageState();
}

class _CustomTripPageState extends State<CustomTripPage> {
  late UserProvider userProvider;
  late CustomTripProvider customTripProvider;

  // Ejemplo de datos (puedes reemplazarlos con los reales)
  final bool hasPendientes = true;

  @override
  void initState() {
    super.initState();

    // Ejecutar después del primer frame
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      userProvider = Provider.of<UserProvider>(context, listen: false);
      customTripProvider = Provider.of<CustomTripProvider>(
        context,
        listen: false,
      );

      if (customTripProvider.availableTrips.isEmpty) {
        await customTripProvider.loadAvailableCustomTrip();
      }

      if (customTripProvider.myTrips.isEmpty && userProvider.user != null) {
        customTripProvider.loadMyTrip(userProvider.user!.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final customTripProvider = Provider.of<CustomTripProvider>(context);

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 150),

            // === SECCIONES ===
            SeccionSolicitudes(),
            SizedBox(height: 20),
            customTripProvider.myTrips.isEmpty
                ? SizedBox()
                : SeccionPendientes(),
            SizedBox(height: 20),
            customTripProvider.historyTrips.isEmpty
                ? SizedBox()
                : SeccionHistorial(),
            SizedBox(height: 60),
          ],
        ),
      ),
    );
  }
}
