import 'package:flutter/material.dart';
import 'package:kave_for_drivers/Components/utils.dart';

class StatisticsWidget extends StatelessWidget {
  const StatisticsWidget({
    super.key,
    required this.elevation,
  });

  final double elevation;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 0,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 5.0),
            child: Text(
              "Estadisticas",
              style: TextStyle(
                fontSize: 18,
                color: Colors.black,
                fontWeight: FontWeight.bold,
                shadows: [
                  Shadow(
                    offset: Offset(3, 3), // Desplazamiento de la sombra
                    blurRadius: 6, // Difuminado
                    color: Colors.black12, // Color de la sombra
                  ),
                ],
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            children: [
              SizedBox(height: 0),
              Card(
                elevation: elevation,
                color: lightenColor(Color(0xFFF57C00), 0.25),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(Icons.star_border_rounded),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Impacto de Prioridad",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Tus días de prioridad estan funcianado ",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.black,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ],
                      ),
    
                      Text(
                        "+ 25%",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                spacing: 10,
                children: [
                  Expanded(
                    child: Card(
                      elevation: elevation,
                      color: lightenColor(Color(0xFFF57C00), 0.25),
                      child: Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.route_outlined, size: 20),
                                SizedBox(width: 5),
                                Text(
                                  "Viajes",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            SizedBox(
                              width: 55,
                              height: 40,
                              child: Stack(
                                alignment: Alignment(0, 0),
                                children: [
                                  Align(
                                    alignment: Alignment(-1, -1),
                                    child: Text(
                                      "3",
                                      style: TextStyle(
                                        color: Color(0xFFF07C2E),
                                        fontSize: 50,
                                        height: .8,
                                      ),
                                    ),
                                  ),
                                  Align(
                                    alignment: Alignment(1, 1),
                                    child: Text(
                                      "/10",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              "Hoy/Semana",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
    
                  Expanded(
                    child: Card(
                      elevation: elevation,
                      color: lightenColor(Color(0xFFF57C00), 0.25),
                      child: Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.payments_rounded, size: 20),
                                SizedBox(width: 5),
                                Text(
                                  "Ingresos",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            SizedBox(
                              height: 40,
                              child: Stack(
                                alignment: Alignment(0, 0),
                                children: [
                                  Align(
                                    alignment: Alignment(-1, -1),
                                    child: Text(
                                      "125",
                                      style: TextStyle(
                                        color: Color(0xFFF07C2E),
                                        fontSize: 50,
                                        height: .8,
                                      ),
                                    ),
                                  ),
                                  Align(
                                    alignment: Alignment(1, 1),
                                    child: Text(
                                      "/850k",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              "Hoy/Semana",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                spacing: 10,
                children: [
                  Expanded(
                    child: Card(
                      elevation: elevation,
                      color: lightenColor(Color(0xFFF57C00), 0.25),
                      child: Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.access_time_rounded,
                                  size: 20,
                                ),
                                SizedBox(width: 5),
                                Text(
                                  "Tiempo en Línea",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Text(
                              "6h 15m",
                              style: TextStyle(
                                color: Color(0xFFF07C2E),
                                fontSize: 39,
                                height: .8,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 5),
                              child: Text(
                                "Hoy",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
    
                  Expanded(
                    child: Card(
                      elevation: elevation,
                      color: lightenColor(Color(0xFFF57C00), 0.25),
                      child: Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.star_half_rounded, size: 20),
                                SizedBox(width: 5),
                                Text(
                                  "Calificacion",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Text(
                              "4.5",
                              style: TextStyle(
                                color: Color(0xFFF07C2E),
                                fontSize: 40,
                                height: .8,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Text(
                                "Promedio",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
    
              SizedBox(height: 100),
            ],
          ),
        ],
      ),
    );
  }
}
