import 'package:flutter/material.dart';

class ElevatedText extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color textColor;
  final FontWeight fontWeight;
  final Shadow shadow;

  const ElevatedText({
    super.key,
    required this.text,
    this.fontSize = 18,
    this.textColor = Colors.black,
    this.fontWeight = FontWeight.bold,
    this.shadow = const Shadow(
      offset: Offset(3, 3),
      blurRadius: 6,
      color: Colors.black12,
    ),
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize,
        color: textColor,
        fontWeight: fontWeight,
        shadows: [shadow],
      ),
    );
  }
}
