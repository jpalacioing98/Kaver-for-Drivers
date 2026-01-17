import 'package:flutter/material.dart';
import 'package:kave_for_drivers/Components/utils.dart';

class StatusWidget extends StatelessWidget {
  const StatusWidget({
    super.key,
    required this.elevation,
  });

  final double elevation;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            spacing: 10,
            children: [
              Expanded(
                child: Card(
                  elevation: elevation,
                  child: Container(
                    height: 70,
                    decoration: BoxDecoration(
                      color: lightenColor(
                        Color(0xFFF57C00),
                        0.25,
                      ), //Color(0xFFF0B52D),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.route_outlined,
                          size: 25,
                          color: Colors.black87,
                        ),
                        SizedBox(height: 7),
                        Text(
                          "En Camino",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.black87,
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
                  child: Container(
                    height: 70,
                    decoration: BoxDecoration(
                      color: lightenColor(Color(0xFFF57C00), 0.25),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.block_rounded,
                          size: 25,
                          color: Colors.black87,
                        ),
                        SizedBox(height: 7),
                        Text(
                          "Ocupado",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.black87,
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
                  child: Container(
                    height: 70,
                    decoration: BoxDecoration(
                      color: lightenColor(Color(0xFFF57C00), 0.25),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.access_time_rounded,
                          size: 25,
                          color: Colors.black87,
                        ),
                        SizedBox(height: 7),
                        Text(
                          "En Turno",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Card(
                  elevation: elevation,
                  child: Container(
                    height: 70,
                    decoration: BoxDecoration(
                      color: lightenColor(Color(0xFFF0B52D), 0.25), // Color(0xFFFAD586),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Color(0xFFF57C00),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.power_settings_new_rounded,
                          size: 25,
                          color: Colors.black87,
                        ),
                        SizedBox(width: 10),
                        Text(
                          "Fuera de Servicio",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
