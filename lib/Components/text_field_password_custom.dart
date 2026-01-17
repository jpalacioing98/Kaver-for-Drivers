import 'package:flutter/material.dart';

class TextFieldPasswordCustom extends StatefulWidget {
  final String labelText;
  final IconData icon;
  final TextEditingController controller;
  const TextFieldPasswordCustom({
    super.key,
    required this.labelText,
    required this.icon,
    required this.controller,
  });

  @override
  State<TextFieldPasswordCustom> createState() =>
      _TextFieldPasswordCustomState();
}

class _TextFieldPasswordCustomState extends State<TextFieldPasswordCustom> {
  bool obscureText = true;
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        fillColor: const Color(0x2EFFFFFF),
        filled: true,
        labelText: widget.labelText,
        labelStyle: TextStyle(color: const Color(0xFF000000)),
        prefixIcon: Icon(widget.icon, color: Colors.black54),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black54),
          borderRadius: BorderRadius.circular(10),
        ),
        suffix: GestureDetector(
          onTap: () {
                    setState(() {
        obscureText = !obscureText;
                    });
                    },
          child: Icon(
            obscureText
                ? Icons.visibility_rounded
                : Icons.visibility_off_rounded,
            color: Colors.black54,
          ),
        ),
      ),
    );
  }
}
