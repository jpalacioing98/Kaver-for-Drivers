import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:kave_for_drivers/pages/login/init_screem.dart';
import 'package:lottie/lottie.dart';
import 'package:page_transition/page_transition.dart';

class SplashScream extends StatefulWidget {
  const SplashScream({super.key});

  @override
  State<SplashScream> createState() => _SplashScreamState();
}

class _SplashScreamState extends State<SplashScream>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFFC14D), // Amarillo dorado más claro
            Color(0xFFD6AA44), // Dorado medio
            Color(0xFFF07C2E), // Naranja
            Color(0xFFE65C2E), // Naranja más oscuro
          ],
          stops: [0.0, 0.35, 0.7, 1.0],
        ),
      ),
      child: AnimatedSplashScreen(
        centered: true,
        splashIconSize: 350,
        backgroundColor: Colors.transparent, // 👈 Importante para ver el degradado
      
        /// 💫 Aquí va la animación Lottie
        splash: Lottie.asset(
          'assets/lottie/taxi2.json',
          controller: _controller,
          width: 450,
          height: 450,
          fit: BoxFit.contain,
          onLoaded: (composition) {
            _controller
              ..duration = composition.duration
              ..forward();
          },
        ),
      
        /// ⏱️ Duración total (igual a la de tu animación Lottie)
        duration: 2000,
      
        /// 🚀 Siguiente pantalla
        nextScreen: ImageAnimationWidget(),
      
        /// ✨ Transición del splash (escala + fade)
        splashTransition: SplashTransition.scaleTransition,
      
        /// 🔀 Transición entre pantallas
        pageTransitionType: PageTransitionType.fade,
      
        /// 🎢 Suavizado
        curve: Curves.easeInOut,
      ),
    );
  }
}

// ============ OPCIONES ALTERNATIVAS DE DEGRADADO ============

// Opción 2: Degradado Diagonal Intenso
/*
decoration: const BoxDecoration(
  gradient: LinearGradient(
    begin: Alignment(-1, -1),
    end: Alignment(1, 1),
    colors: [
      Color(0xFFFFD65A), // Dorado brillante
      Color(0xFFD6AA44), // Dorado
      Color(0xFFF07C2E), // Naranja
      Color(0xFFD64B2E), // Naranja rojizo
    ],
    stops: [0.0, 0.3, 0.65, 1.0],
  ),
),
*/

// Opción 3: Degradado Radial (desde el centro)
/*
decoration: const BoxDecoration(
  gradient: RadialGradient(
    center: Alignment.center,
    radius: 1.2,
    colors: [
      Color(0xFFFFC14D), // Centro dorado claro
      Color(0xFFD6AA44), // Dorado medio
      Color(0xFFF07C2E), // Naranja
      Color(0xFFCC5C2E), // Borde naranja oscuro
    ],
    stops: [0.0, 0.35, 0.7, 1.0],
  ),
),
*/

// Opción 4: Degradado Vertical Suave
/*
decoration: const BoxDecoration(
  gradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFFFE57F), // Amarillo suave
      Color(0xFFFFD54F), // Amarillo dorado
      Color(0xFFFFB74D), // Naranja claro
      Color(0xFFFF9800), // Naranja
      Color(0xFFF57C00), // Naranja intenso
    ],
    stops: [0.0, 0.25, 0.5, 0.75, 1.0],
  ),
),
*/

// Opción 5: Degradado con Múltiples Tonos (Premium)
/*
decoration: const BoxDecoration(
  gradient: LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFFE082), // Amarillo pastel
      Color(0xFFFFD54F), // Amarillo dorado
      Color(0xFFFFB74D), // Naranja claro
      Color(0xFFFFA726), // Naranja medio
      Color(0xFFFF9800), // Naranja
      Color(0xFFF57C00), // Naranja oscuro
      Color(0xFFE65100), // Naranja muy oscuro
    ],
    stops: [0.0, 0.15, 0.3, 0.45, 0.6, 0.8, 1.0],
  ),
),
*/