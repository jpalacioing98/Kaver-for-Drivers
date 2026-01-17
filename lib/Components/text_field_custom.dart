import 'package:flutter/material.dart';

class TextFieldCustom extends StatelessWidget {
  final String labelText;
  final IconData icon;
  final TextEditingController controller;

  const TextFieldCustom({
    super.key, required this.labelText, required this.icon, required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        fillColor: const Color.fromARGB(47, 255, 255, 255),
        filled: true,
        labelText: labelText,
        labelStyle: TextStyle(
          color: const Color.fromARGB(255, 0, 0, 0),
        ),
        prefixIcon: Icon(
         icon,
          color: Colors.black54,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
