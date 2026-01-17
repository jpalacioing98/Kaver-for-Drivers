
import 'package:flutter/material.dart';
import 'package:kave_for_drivers/Components/utils.dart';

import 'package:kave_for_drivers/pages/custom/historial_item.dart';
import 'package:kave_for_drivers/providers/package_provider.dart';
import 'package:provider/provider.dart';

class SeccionHistorial extends StatefulWidget {
  
  const SeccionHistorial({super.key, });

  @override
  State<SeccionHistorial> createState() => _SeccionHistorialState();
}

class _SeccionHistorialState extends State<SeccionHistorial> {
  @override
  Widget build(BuildContext context) {
   final packageProvider = Provider.of<PackageProvider>(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Historial de Encomiendas',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Container(
          height: packageProvider.historyPackages.length == 1?100:packageProvider.historyPackages.length>2? 280:180,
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
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: packageProvider.historyPackages.length,
            itemBuilder: (context, index) {
              final h = packageProvider.historyPackages[index];
              return HistorialItem(
                titulo: h.title,
                estado: h.status,
                fecha: "${h.arrivalTime!.day} ${getMonthAbbreviation(h.arrivalTime!.month)}",
              );
            },
          ),
        ),
      ],
    );
  }
}
