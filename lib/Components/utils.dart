
import 'package:flutter/material.dart';

String getMonthAbbreviation(int month) {
  const months = [
    'Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun',
    'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'
  ];

  if (month < 1 || month > 12) {
    throw ArgumentError('El mes debe estar entre 1 y 12');
  }

  return months[month - 1];
}


Color lightenColor(Color color, [double amount = 0.1]) {
  assert(amount >= 0 && amount <= 1, 'Amount debe estar entre 0 y 1');

  final hsl = HSLColor.fromColor(color);
  final hslLight = hsl.withLightness((hsl.lightness + amount).clamp(0.0, 1.0));

  return hslLight.toColor();
}

Color darkenColor(Color color, [double amount = 0.1]) {
  assert(amount >= 0 && amount <= 1, 'Amount debe estar entre 0 y 1');

  final hsl = HSLColor.fromColor(color);
  final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));

  return hslDark.toColor();
}