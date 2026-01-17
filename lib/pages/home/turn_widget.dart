import 'package:flutter/material.dart';
import 'package:kave_for_drivers/Components/utils.dart';

class TurnWidget extends StatelessWidget {
  const TurnWidget({
    super.key,
    required this.elevation,
  });

  final double elevation;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: elevation,
      // color: Color(0xFFFAD586),//lightenColor(Color(0xFFF0B52D), 0.25),
      child: Padding(
        padding: const EdgeInsets.all(0),
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: 230,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                lightenColor(Color(0xFFF0B52D), 0.25),
                Color(0xFFFAD586),
                lightenColor(Color(0xFFF57C00), 0.25),
              ],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                //titulo
                Text("Tu turno actual", style: TextStyle(fontSize: 12)),
                // turno
                Padding(
                  padding: const EdgeInsets.only(right: 5.0),
                  child: SizedBox(
                    width: 90,
                    height: 90,
                    child: Stack(
                      alignment: Alignment(0, 0),
                      children: [
                        Align(
                          alignment: Alignment(-1, -1),
                          child: Text(
                            "3",
                            style: TextStyle(
                              color: Color(0xFFF07C2E),
                              fontSize: 120,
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
                ),
                //subtitulo
                Text("Conductores disponibles"),
                //locacion
                Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.location_pin),
                    Text(
                      "Valledupar",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
