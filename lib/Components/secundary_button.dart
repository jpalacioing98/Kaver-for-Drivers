import 'package:flutter/material.dart';

class SecundaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  const SecundaryButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFEBD6A7),
        minimumSize: const Size(double.infinity, 50),

        foregroundColor: Color(0xFFF07C2E),
        // Color del texto
        side: BorderSide(
          color: Color(0xFFF07C2E),
          width: 1.0,
        ), // Borde del botón

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 6,
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    );
  }
}
