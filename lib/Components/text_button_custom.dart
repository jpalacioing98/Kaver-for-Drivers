import 'package:flutter/material.dart';

class TextButtonCustom extends StatelessWidget {
  const TextButtonCustom({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {},
      child: const Text(
        '¿Olvidaste tu contraseña?',
        style: TextStyle(color: Colors.black54),
      ),
    );
  }
}
