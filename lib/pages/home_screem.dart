// ============== HOME SCREEN ==============
import 'package:flutter/material.dart';
import 'package:kave_for_drivers/Components/appbar.dart';
import 'package:kave_for_drivers/Components/bottonavbar.dart';
import 'package:kave_for_drivers/Components/notification_drawer.dart';
import 'package:kave_for_drivers/pages/custom/custom_page.dart';
import 'package:kave_for_drivers/pages/home/home_page.dart';
import 'package:kave_for_drivers/pages/parcel/parcel_page.dart';
import 'package:kave_for_drivers/pages/trip/trip_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 3;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final List<Widget> _pages = [
    const HomePage(),
    const TripPage(),
    const ParcelPage(),
    const CustomTripPage(),
  ];
  final List<String> _titles = ["Inicio", "Viajes", "Encomiendas", "Fletes"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Color(0xFFF0F2F5),
      resizeToAvoidBottomInset: false,
      extendBodyBehindAppBar: true,
      extendBody: true,
      appBar: ClipPathAppBar1(
        height: 150,
        title: _titles[_selectedIndex],
        onNotificationPressed: () {
          print("hola");
          _scaffoldKey.currentState?.openEndDrawer();
        },
      ),
      endDrawer: NotificationDrawer(),
      body: _pages[_selectedIndex],
      bottomNavigationBar: CurvedBottomNavBar2(
        selectedIndex: _selectedIndex,
        onTabTapped: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
