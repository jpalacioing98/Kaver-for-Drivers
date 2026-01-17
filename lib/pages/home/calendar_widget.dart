import 'package:flutter/material.dart';
import 'package:kave_for_drivers/Components/utils.dart';

class CalendarWidget extends StatelessWidget {
  const CalendarWidget({super.key, required this.elevation});

  final double elevation;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 5.0),
            child: Text(
              "Dias de Prioridad",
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
          SizedBox(height: 0),
          Card(
            elevation: elevation,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    lightenColor(Color(0xFFF57C00), 0.25),
                    Color(0xFFFAD586),
                    lightenColor(Color(0xFFF0B52D), 0.25),
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CalendarItem(
                      weekenDay: "LUN",
                      day: "10",
                      priority: 1,
                      selected: false,
                    ),
                    CalendarItem(
                      weekenDay: "MAR",
                      day: "11",
                      priority: 2,
                      selected: false,
                    ),
                    CalendarItem(
                      weekenDay: "MIE",
                      day: "12",
                      priority: 3,
                      selected: false,
                    ),
                    CalendarItem(
                      weekenDay: "JUE",
                      day: "13",
                      priority: 2,
                      selected: false,
                    ),
                    CalendarItem(
                      weekenDay: "VIE",
                      day: "14",
                      priority: 1,
                      selected: true,
                    ),
                    CalendarItem(
                      weekenDay: "SAB",
                      day: "15",
                      priority: 2,
                      selected: false,
                    ),
                    CalendarItem(
                      weekenDay: "DOM",
                      day: "16",
                      priority: 3,
                      selected: false,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CalendarItem extends StatelessWidget {
  const CalendarItem({super.key, 
    required this.day,
    required this.weekenDay,
    required this.priority,
    required this.selected,
  });

 

  final String day;
  final String weekenDay;
  final int priority;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            weekenDay,
            style: TextStyle(
              fontSize: 14,
              color: Colors.black,
              fontWeight: FontWeight.w300,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: !selected ? Colors.transparent : Color(0xFFF07C2E),
            ),
            child: Padding(
              padding: const EdgeInsets.all(5.0),
              child: Text(
                day,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Icon(
            priority == 1
                ? Icons.star_border_rounded
                : priority == 2
                ? Icons.star_half_rounded
                : Icons.star_rounded,
            size: 20,
            color: selected ? Color(0xFFF07C2E) : Colors.black45,
          ),
        ],
      ),
    );
  }

    CalendarItem copyWith({String? day, String? weekenDay, int? priority, bool? selected,}) {
      return CalendarItem(
        day: day ?? this.day,
    weekenDay: weekenDay ?? this.weekenDay,
    priority: priority ?? this.priority,
    selected: selected ?? this.selected,
      );
    }
}
