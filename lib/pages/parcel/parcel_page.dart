import 'package:flutter/material.dart';
import 'package:kave_for_drivers/pages/parcel/seccion_historial.dart';
import 'package:kave_for_drivers/pages/parcel/seccion_pendientes.dart';
import 'package:kave_for_drivers/pages/parcel/seccion_solicitudes.dart';

import 'package:kave_for_drivers/providers/package_provider.dart';
import 'package:kave_for_drivers/providers/user_provider.dart';
import 'package:provider/provider.dart';

class ParcelPage extends StatefulWidget {
  const ParcelPage({super.key});

  @override
  State<ParcelPage> createState() => _ParcelPageState();
}

class _ParcelPageState extends State<ParcelPage> {
  late UserProvider userProvider;
  late PackageProvider packageProvider;

  // Ejemplo de datos (puedes reemplazarlos con los reales)
  final bool hasPendientes = true;

  @override
  void initState() {
    super.initState();

    // Ejecutar después del primer frame
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      userProvider = Provider.of<UserProvider>(context, listen: false);
      packageProvider = Provider.of<PackageProvider>(context, listen: false);

      if (packageProvider.availablePackages.isEmpty) {
        await packageProvider.loadAvailablePackages();
        
      }

      if (packageProvider.myPackages.isEmpty && userProvider.user != null) {
        packageProvider.loadMyPackages(userProvider.user!.id);
      }
    });
  }

  // Cambia a false para probar el texto vacío
  @override
  Widget build(BuildContext context) {
    userProvider = Provider.of<UserProvider>(context);
    packageProvider = Provider.of<PackageProvider>(context);

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 150),

            // 🔹 SECCIÓN SOLICITUDES
            SeccionSolicitudes(),
            const SizedBox(height: 25),
            // 🔹 SECCIÓN PENDIENTES (condicional)
            packageProvider.myPackages.isEmpty
                ? SizedBox()
                : SeccionPendientes(),

            const SizedBox(height: 25),

            // 🔹 SECCIÓN HISTORIAL
            packageProvider.historyPackages.isEmpty
                ? SizedBox()
                : SeccionHistorial(),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
