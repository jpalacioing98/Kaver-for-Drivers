import 'package:flutter/material.dart';
import 'package:kave_for_drivers/Components/elevated_text.dart';

import 'package:kave_for_drivers/pages/trip/card_trip.dart';
import 'package:kave_for_drivers/pages/trip/history_trips.dart';

class TripPage extends StatefulWidget {
  const TripPage({super.key});

  @override
  State<TripPage> createState() => _TripPageState();
}

class _TripPageState extends State<TripPage> {
  double elevation = 10;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 150),
          CardTrip(elevation: elevation, empty: false, withPackage: false,),
          SizedBox(height: 20),
          ElevatedText(text: "Historial de Viajes"),
          HistoryTrips(height: 240),
        ],
      ),
    );
  }
}
