import 'package:flutter/material.dart';
import 'package:kave_for_drivers/pages/trip/ongoing_trip_page.dart';

class TripManagementPage extends StatelessWidget {
  const TripManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Gestión de Viajes',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          // Mapa simulado (puedes reemplazar con un widget real de mapa)
          Container(
            color: Colors.teal.shade100,
            child: const Center(
              child: Text(
                "INTERATIO MAP",
                style: TextStyle(fontSize: 18, color: Colors.black45),
              ),
            ),
          ),

          // Botón flotante del mapa
          Positioned(
            top: 16,
            right: 16,
            child: FloatingActionButton(
              backgroundColor: Colors.blue.shade800,
              onPressed: () {},
              child: const Icon(Icons.map, color: Colors.white),
            ),
          ),

          // Tarjeta inferior con detalles del viaje
          DraggableScrollableSheet(
            initialChildSize: 0.45,
            minChildSize: 0.35,
            maxChildSize: 0.65,
            builder: (context, scrollController) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: Offset(0, -3),
                    ),
                  ],
                ),
                child: ListView(
                  controller: scrollController,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        margin: const EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: const [
                            Icon(Icons.people_outline, color: Colors.blueAccent),
                            SizedBox(width: 6),
                            Text(
                              "Pasajero/cupo",
                              style: TextStyle(color: Colors.black54),
                            ),
                          ],
                        ),
                        Row(
                          children: const [
                            Icon(Icons.route_outlined, color: Colors.blueAccent),
                            SizedBox(width: 6),
                            Text("Distancia", style: TextStyle(color: Colors.black54)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text("3 / 4", style: TextStyle(fontWeight: FontWeight.bold)),
                        Text("85 km", style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 15),
                    const Divider(),
                    const SizedBox(height: 10),
                    const Row(
                      children: [
                        Icon(Icons.location_on_outlined, color: Colors.blueAccent),
                        SizedBox(width: 8),
                        Text("Origen",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 35, top: 4),
                      child: Text("Term. La Bandera, Caracas",
                          style: TextStyle(color: Colors.black87)),
                    ),
                    const SizedBox(height: 12),
                    const Row(
                      children: [
                        Icon(Icons.flag_outlined, color: Colors.orangeAccent),
                        SizedBox(width: 8),
                        Text("Destino",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 35, top: 4),
                      child: Text("Term. de Pasajeros, Valencia",
                          style: TextStyle(color: Colors.black87)),
                    ),
                    const SizedBox(height: 15),
                    const Divider(),
                    const SizedBox(height: 10),
                    const Row(
                      children: [
                        Icon(Icons.inventory_2_outlined, color: Colors.green),
                        SizedBox(width: 8),
                        Text("Paquetes",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 35, top: 4),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("• Caja de repuestos"),
                          Text("• Documentos urgentes"),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (_)=> OngoingTripPage()));
                        },
                        icon: const Icon(Icons.play_arrow),
                        label: const Text(
                          "Iniciar Viaje",
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue.shade800,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
