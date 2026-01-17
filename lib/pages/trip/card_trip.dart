import 'package:flutter/material.dart';
import 'package:kave_for_drivers/Components/utils.dart';
import 'package:kave_for_drivers/pages/trip/trip_management_page.dart';

class CardTrip extends StatelessWidget {
  const CardTrip({super.key, required this.elevation, required this.empty, required this.withPackage});

  final double elevation;
  final bool empty;
  final bool withPackage;
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: elevation,

      child: Stack(
        alignment: Alignment(0, 0),
        children: [
          // Fondo GIF
          Container(
            width: MediaQuery.of(context).size.width,
            height: 300, // Ajusta la altura según sea necesario
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                image: AssetImage(
                  'assets/images/background.gif',
                ), // Ruta del GIF
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Capa de color blanco con opacidad
          Container(
            width: MediaQuery.of(context).size.width,
            height: 300,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  lightenColor(Color(0xFFF0B52D), 0.25).withAlpha(100),
                  Color(0xFFFAD586).withAlpha(150),
                  lightenColor(Color(0xFFF57C00), 0.25).withAlpha(230),
                ],
              ),
            ),
          ),
          // Contenido encima del fondo
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: empty ? _emptyTrip() : _tripData(context),
          ),
        ],
      ),
    );
  }

  Column _emptyTrip() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "No hay viajes asignados",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 8),
        Text(
          "Cuando tengas un viaje asignado, lo verás aquí.",
          style: TextStyle(fontSize: 16, color: Colors.black54),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  SizedBox _tripData(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: 268,
      child: Column(
        children: [
          withPackage?SizedBox(height: 6): SizedBox(height: 15),
          //  ORIGEN - DESTINO
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              //ORIGEN
              _pointItem("Urumita, La Guajira"),

              //DESTINO
              _pointItem("Valledupar, Cesar", origin: false),
            ],
          ),
          withPackage?SizedBox(height: 15): SizedBox(height: 30),
          // TRIP DATA
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _tripDataITem(Icons.group_outlined, "Pasajeros", "3/4"),
              _tripDataITem(Icons.route_rounded, "Distancia", "120km"),
              _tripDataITem(Icons.access_time, "Aprox.", "40 min"),
            ],
          ),
           withPackage?SizedBox(height: 15): SizedBox(height: 0),
          withPackage? Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [

              _tripDataITem(Icons.inventory_outlined, "Paquetes", "2"),
            ],
          ):SizedBox(),
          withPackage?SizedBox(height: 10): SizedBox(height: 30),
          //ACCION
          TextButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_)=> TripManagementPage() ));
            },
            child: const Text(
              'Ver Ruta',
              style: TextStyle(color: Colors.black54),
            ),
          ),
        ],
      ),
    );
  }

  SizedBox _pointItem(String data, {bool origin = true}) {
    return SizedBox(
      width: 100,
      
      child: Column(
        children: [
          Icon(
            origin ? Icons.my_location_rounded : Icons.flag_rounded,
            size: 40,
            color: const Color(0xFF444444),
          ),
          Text(
            origin ? "Origen:" : "Destino",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w300),
          ),

          Text(
            data,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  SizedBox _tripDataITem(IconData icon, String name, String data) {
    return SizedBox(
      child: Row(
        children: [
          Icon(icon, size: 30, color: const Color(0xFF444444),),
          SizedBox(width: 5),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
              Text(
                name,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w300,
                  height: .8,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
