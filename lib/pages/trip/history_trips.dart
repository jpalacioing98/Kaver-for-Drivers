import 'package:flutter/material.dart';
import 'package:kave_for_drivers/Components/utils.dart';

class HistoryTrips extends StatefulWidget {
  final double height;
  const HistoryTrips({super.key, required this.height});

  @override
  State<HistoryTrips> createState() => _HistoryTripsState();
}

class _HistoryTripsState extends State<HistoryTrips> {
  final List<Map<String, String>> trips = [
    {
      'date': '10 de Julio, 2024',
      'route': 'Ciudad A > Ciudad B',
      'distance': '120 km',
    },
    {
      'date': '09 de Julio, 2024',
      'route': 'Ciudad B > Ciudad C',
      'distance': '85 km',
    },
    {
      'date': '08 de Julio, 2024',
      'route': 'Ciudad C > Ciudad D',
      'distance': '150 km',
    },
    {
      'date': '07 de Julio, 2024',
      'route': 'Ciudad D > Ciudad E',
      'distance': '95 km',
    },
    {
      'date': '06 de Julio, 2024',
      'route': 'Ciudad E > Ciudad F',
      'distance': '110 km',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height,
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Color(0xFFF57C00),width: 2,)),
      ),
     
      child: ListView.builder(
        padding: EdgeInsets.only(top: 12),
        itemCount: trips.length,
        itemBuilder: (context, index) {
          final trip = trips[index];
          return _buildTripItem(
            trip['date']!,
            trip['route']!,
            trip['distance']!,
          );
        },
      ),
    );
  }

  Widget _buildTripItem(String date, String route, String distance) {
    return Card(
      color: Color(0xFFF57C00),
      elevation: 8,
      margin: EdgeInsets.only(bottom: 12,right: 5),
      child: Padding(
        padding: const EdgeInsets.only(left: 10),
        child: Container(
          decoration: BoxDecoration(
            color: lightenColor(Color(0xFFF0B52D), 0.25),
            borderRadius: BorderRadius.circular(10),
          ),

          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: lightenColor(Color(0xFFF57C00), 0.25),
                      ),
                      child: Icon(Icons.check_rounded),
                    ),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          route,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          date,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w200,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.route_outlined,
                      color: lightenColor(Color(0xFFF57C00), 0.2),
                    ),
                    Text(
                      distance,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.normal,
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
