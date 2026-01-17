import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:kave_for_drivers/pages/home_screem.dart';
import 'package:kave_for_drivers/pages/login/splash_screem.dart';
import 'package:kave_for_drivers/providers/custom_trip_provider.dart';
import 'package:kave_for_drivers/providers/package_provider.dart';
import 'package:kave_for_drivers/providers/user_provider.dart';
import 'package:provider/provider.dart';

void main() async {
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(statusBarColor: Colors.transparent),
  );
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('es');
  await dotenv.load();
  final userProvider = UserProvider();
  
  await userProvider.loadUserFromStorage();
  final packageProvider = PackageProvider();
  await packageProvider.init(); 
  //await packageProvider.clearRejectedPackages();
  final customTripProvider = CustomTripProvider();
  await customTripProvider.init();
  // await userProvider.validate();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => userProvider),
        ChangeNotifierProvider(create: (_) => packageProvider),
        ChangeNotifierProvider(create: (_) => customTripProvider),
      ],

      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFF0B52D)),
      ),
      home: userProvider.isAuthenticated ? const HomeScreen() : SplashScream(),
    );
  }
}
