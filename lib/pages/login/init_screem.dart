import 'dart:async';
import 'package:flutter/material.dart';

import 'package:kave_for_drivers/Components/primary_button.dart';
import 'package:kave_for_drivers/Components/text_button_custom.dart';
import 'package:kave_for_drivers/Components/text_field_custom.dart';
import 'package:kave_for_drivers/Components/text_field_password_custom.dart';
import 'package:kave_for_drivers/pages/home_screem.dart';
import 'package:kave_for_drivers/providers/user_provider.dart';
import 'package:provider/provider.dart';

class ImageAnimationWidget extends StatefulWidget {
  const ImageAnimationWidget({super.key});

  @override
  State<ImageAnimationWidget> createState() => _ImageAnimationWidgetState();
}

class _ImageAnimationWidgetState extends State<ImageAnimationWidget>
    with TickerProviderStateMixin {
  late TextEditingController _emailEditingController;
  late TextEditingController _passwordEditingController;
  late AnimationController _entryController;
  late AnimationController _moveController;
  late Animation<double> _fadeInAnimation;
  late Animation<double> _scaleInAnimation;
  late Animation<Offset> _moveUpAnimation;

  bool _showLogo = true; // Controlará cuándo mostrar los demás widgets

  @override
  void initState() {
    super.initState();
    _emailEditingController = TextEditingController();
    _passwordEditingController = TextEditingController();
    // 🎬 Controlador de entrada (fade + zoom in)
    _entryController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    // 🎬 Controlador de movimiento hacia arriba
    _moveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    // Definimos animaciones de entrada
    _fadeInAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _entryController, curve: Curves.easeInOut),
    );

    _scaleInAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _entryController, curve: Curves.easeOutBack),
    );

    // Definimos animación de movimiento hacia arriba
    _moveUpAnimation = Tween<Offset>(
      begin: Offset(0, 0),
      end: const Offset(0, -.5), // Desplaza el logo hacia arriba
    ).animate(
      CurvedAnimation(parent: _moveController, curve: Curves.easeInOut),
    );

    // ⏱️ Iniciar secuencia
    _startSequence();
  }

  Future<void> _startSequence() async {
    // 1️⃣ Entrada del logo
    await _entryController.forward();

    // 2️⃣ Espera 2 segundos
    await Future.delayed(const Duration(milliseconds: 700));

    // 3️⃣ Mover logo hacia arriba
    await _moveController.forward();

    // 4️⃣ Mostrar los demás componentes
    setState(() {
      _showLogo = false;
    });
  }

  @override
  void dispose() {
    _entryController.dispose();
    _moveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context, listen: false);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color(0xFFD6AA44),
      body: Container(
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
        child: Stack(
          alignment: Alignment(0, 0),
          children: [
            // 🟡 Logo con animaciones combinadas
            Align(
              alignment: Alignment(0, 0),
              child: SlideTransition(
                position: _moveUpAnimation,
                child: AnimatedBuilder(
                  animation: Listenable.merge([
                    _entryController,
                    _moveController,
                  ]),
                  builder: (context, child) {
                    return Opacity(
                      opacity: _fadeInAnimation.value,
                      child: Transform.scale(
                        scale: _scaleInAnimation.value,
                        child: child,
                      ),
                    );
                  },
                  child: Image.asset(
                    'assets/images/kave.png',
                    width: 450,
                    height: 450,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),

            // ⚪ Ejemplo de otros componentes que aparecerán después
            if (!_showLogo)
              Align(
                alignment: Alignment(0, -.45),
                child: AnimatedOpacity(
                  opacity: 1,
                  duration: const Duration(milliseconds: 800),
                  child: const Text(
                    "Viaja Rapido, Viaja Seguro",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black45,
                    ),
                  ),
                ),
              ),
            if (!_showLogo)
              Align(
                alignment: Alignment(0, .9),
                child: AnimatedOpacity(
                  opacity: 1,
                  duration: const Duration(milliseconds: 800),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 50),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextFieldCustom(
                          labelText: 'Correo electrónico',
                          icon: Icons.email_outlined,
                          controller: _emailEditingController,
                        ),
                        const SizedBox(height: 16),
                        TextFieldPasswordCustom(
                          labelText: 'Contraseña',
                          icon: Icons.lock_outline,
                          controller: _passwordEditingController,
                        ),
                        const SizedBox(height: 40),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 9.0),
                          child: PrimaryButton(
                            text: 'Iniciar sesión',
                            onPressed: () async {

                              final email = _emailEditingController.text.trim();
                              final password =
                                  _passwordEditingController.text.trim();


                              print("${email} ${password}");
                              if (email.isEmpty || password.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Ingresa tus credenciales'),
                                  ),
                                );
                                return;
                              }

                              final success = await userProvider.login(
                                email,
                                password,
                              );

                              if (success) {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const HomeScreen(),
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Credenciales inválidas'),
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                        const SizedBox(height: 20),
                        TextButtonCustom(),
                        const SizedBox(height: 170),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              "¿No tienes cuenta? ",
                              style: TextStyle(color: Colors.black54),
                            ),
                            GestureDetector(
                              onTap: () {},
                              child: const Text(
                                'Regístrate',
                                style: TextStyle(
                                  color: Colors.black87,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
