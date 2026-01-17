import 'package:flutter/material.dart';
import 'package:kave_for_drivers/Components/utils.dart';
import 'package:kave_for_drivers/models/package_trip.dart';
import 'package:kave_for_drivers/pages/parcel/parcel_info.dart';
import 'package:kave_for_drivers/providers/package_provider.dart';
import 'package:provider/provider.dart';

class PendienteItem extends StatefulWidget {
  final String titulo;
  final String destino;
  final String fecha;
  final PackageTrip package;

  const PendienteItem({
    super.key,
    required this.titulo,
    required this.destino,
    required this.fecha,
    required this.package,
    
  });

  @override
  State<PendienteItem> createState() => _PendienteItemState();
}

class _PendienteItemState extends State<PendienteItem> {
  @override
  Widget build(BuildContext context) {
    final packageProvider = Provider.of<PackageProvider>(context);
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      margin: const EdgeInsets.only(bottom: 12),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Leading - Ícono de camión
            Container(
              width: 56,
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: const Icon(
                Icons.local_shipping,
                color: Colors.orange,
                size: 28,
              ),
            ),

            // Contenido principal
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.titulo,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Hasta: ${widget.destino}',
                      style: TextStyle(color: Colors.grey[700], fontSize: 14),
                    ),
                    Text(
                      widget.fecha,
                      style: TextStyle(color: Colors.grey[600], fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),

            // Trailing - Botones de acción (ocupa todo el alto)
            Container(
              width: 50,
              decoration: BoxDecoration(
                color: lightenColor(Color(0xFFF07C2E), 0.2),
                borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(14),
                  bottomRight: Radius.circular(14),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    onPressed: () {
                      // Acción pendiente
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (_) => PackageDetailView(
                                packageData: widget.package.toJson(),
                              ),
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.pending_actions,
                      color: Colors.black87,
                      size: 24,
                    ),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  IconButton(
                    onPressed: (){
                      print(widget.package.id);
                        packageProvider.cancelPackage(widget.package.id);
                        setState(() {
                          packageProvider.loadAvailablePackages();
                          packageProvider.loadMyPackages(widget.package.driverId!);
                        });
                    },
                    icon: const Icon(
                      Icons.dangerous_sharp,
                      color: Colors.black87,
                      size: 24,
                    ),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
