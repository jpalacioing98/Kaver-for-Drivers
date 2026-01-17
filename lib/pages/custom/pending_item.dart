import 'package:flutter/material.dart';
import 'package:kave_for_drivers/Components/utils.dart';
import 'package:kave_for_drivers/models/custom_trip.dart';
import 'package:kave_for_drivers/pages/custom/custum_trip_details.dart';
import 'package:kave_for_drivers/providers/custom_trip_provider.dart';
import 'package:provider/provider.dart';
class PendingItem extends StatefulWidget {
  const PendingItem({super.key, required this.item});

  final CustomTrip item;

  @override
  State<PendingItem> createState() => _PendingItemState();
}

class _PendingItemState extends State<PendingItem> {
  bool _isLoading = false;
   late CustomTripProvider customTripProvider;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    customTripProvider = Provider.of<CustomTripProvider>(context, listen: false);

  }

  @override
  Widget build(BuildContext context) {
    
    return Card(
      child: ListTile(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CustomTripDetailView(
                trip: widget.item,
              ),
            ),
          );
        },
        onLongPress: () {
          _showCancelTripDialog(context);
        },
        leading: _isLoading
            ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(Icons.local_shipping_rounded, color: Colors.amber),
        title: Text(
          widget.item.notes ?? 'Sin notas',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(widget.item.status.name.toUpperCase()),
        trailing: Text(
          "${widget.item.departureTime!.day} ${getMonthAbbreviation(widget.item.departureTime!.month)}",
          style: const TextStyle(color: Colors.black54),
        ),
      ),
    );
  }

  void _showCancelTripDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Row(
            children: [
              Icon(Icons.warning_rounded, color: Colors.orange[700], size: 28),
              const SizedBox(width: 12),
              const Text('Cancelar viaje'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '¿Estás seguro de que deseas cancelar este viaje?',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Viaje #${widget.item.id}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.item.notes ?? 'Sin notas',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Esta acción liberará el viaje y quedará disponible para otros conductores.',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: Text(
                'No, mantener',
                style: TextStyle(
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                _cancelTrip();
                setState(() {
                  customTripProvider.loadAvailableCustomTrip();
                  customTripProvider.loadMyTrip(widget.item.driverId!);
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
              ),
              child: const Text(
                'Sí, cancelar',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _cancelTrip() async {
    setState(() {
      _isLoading = true;
    });

    try {
      // TODO: Reemplaza con tu servicio real de API
      // final response = await CustomTripService.driverCancelTrip(widget.item.id);
      
     final response = await customTripProvider.cancelTrip(widget.item.id);

      print(response);

      if (!mounted) return;

      // Mostrar mensaje de éxito
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.white),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Viaje #${widget.item.id} cancelado exitosamente',
                ),
              ),
            ],
          ),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          duration: const Duration(seconds: 3),
        ),
      );

      // Aquí puedes:
      // 1. Actualizar el estado en tu provider/bloc
      // 2. Recargar la lista de viajes
      // 3. Navegar a otra pantalla
      // Ejemplo: context.read<TripProvider>().refreshTrips();

    } catch (e) {
      if (!mounted) return;

      // Mostrar mensaje de error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.error_outline, color: Colors.white),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Error al cancelar el viaje: ${e.toString()}',
                ),
              ),
            ],
          ),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          duration: const Duration(seconds: 4),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
}