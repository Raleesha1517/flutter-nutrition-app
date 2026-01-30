import 'package:flutter/material.dart';

ThemeData lightMode = ThemeData(
  brightness: Brightness.light,
  colorScheme: const ColorScheme.light(
    background: Color.fromARGB(
      255,
      246,
      238,
      244,
    ), // Very soft blush (easy on eyes)
    surface: Color.fromARGB(255, 251, 243, 247), // Cards & containers
    primary: Color(0xFFF472B6), // Strawberry pink (main buttons)
    secondary: Color(0xFFF9A8D4), // Soft candy pink
    tertiary: Color(0xFFFBCFE8), // Pastel highlight pink
    inversePrimary: Color(0xFFDB2777), // Strong accent pink
    onPrimary: Color(0xFFFFFFFF), // Text on buttons
    onBackground: Color(0xFF4A044E), // Text color
    onSurface: Color(0xFF4A044E),
  ),
);
