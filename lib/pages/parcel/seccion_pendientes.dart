import 'package:flutter/material.dart';
import 'package:kave_for_drivers/Components/elevated_text.dart';
import 'package:kave_for_drivers/pages/parcel/pendiente_item.dart';
import 'package:kave_for_drivers/providers/package_provider.dart';
import 'package:provider/provider.dart';

class SeccionPendientes extends StatefulWidget {
  
  const SeccionPendientes({super.key, });

  @override
  State<SeccionPendientes> createState() => _SeccionPendientesState();
}

class _SeccionPendientesState extends State<SeccionPendientes> {
  @override
  Widget build(BuildContext context) {
    // Cambia este valor según tus datos dinámicos
    final packageProvider = Provider.of<PackageProvider>(context);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ElevatedText(text: "Pendientes"),
        const SizedBox(height: 12),
        Container(
          height: packageProvider.myPackages.length == 1?140:packageProvider.myPackages.length>2? 380:260,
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
              packageProvider.myPackages.isEmpty
                  ? const Center(
                    child: Text(
                      'No hay encomiendas pendientes disponibles',
                      style: TextStyle(color: Colors.black54, fontSize: 15),
                    ),
                  )
                  : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount:  packageProvider.myPackages.length,
                    itemBuilder: (context, index) {
                      final p = packageProvider.myPackages[index];
                      return PendienteItem(
                        titulo: p.title,
                        destino: p.deliveryAddress!.addressText,
                        fecha: p.createdAt.toString(),
                        package: p,
                      
                      );
                    },
                  ),
        ),
      ],
    );
  }
}
