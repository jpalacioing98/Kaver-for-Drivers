import 'package:flutter/material.dart';

import 'package:kave_for_drivers/pages/home/calendar_widget.dart';
import 'package:kave_for_drivers/pages/home/statistics_widget.dart';
import 'package:kave_for_drivers/pages/home/status_widget.dart';
import 'package:kave_for_drivers/pages/home/turn_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  double elevation = 5;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 150),
            //TURNO
            TurnWidget(elevation: elevation),
            SizedBox(height: 10),
            //Estados
            StatusWidget(elevation: elevation),
            SizedBox(height: 10),
            //calendario
            CalendarWidget(elevation: elevation),
            SizedBox(height: 30),
            //ESTADISTICAS
            StatisticsWidget(elevation: elevation),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
