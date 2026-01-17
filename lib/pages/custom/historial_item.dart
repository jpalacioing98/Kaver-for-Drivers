import 'package:flutter/material.dart';

class HistorialItem extends StatelessWidget {
  final String titulo;
  final String estado;
  final String fecha;

  const HistorialItem({super.key, 
    required this.titulo,
    required this.estado,
    required this.fecha,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(Icons.check_circle, color: Colors.green),
        title: Text(
          titulo,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(estado),
        trailing: Text(fecha),
      ),
    );
  }
}
