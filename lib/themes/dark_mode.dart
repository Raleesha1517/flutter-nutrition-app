import 'package:flutter/material.dart';

ThemeData boyTheme = ThemeData(
  brightness: Brightness.dark,
  colorScheme: const ColorScheme.dark(
    background: Color.fromARGB(255, 199, 211, 238), // Deep navy (easy on eyes)
    surface: Color.fromARGB(255, 218, 229, 247), // Card backgrounds
    primary: Color(0xFF60A5FA), // Soft sky blue (main actions)
    secondary: Color(0xFF38BDF8), // Playful cyan blue
    tertiary: Color(0xFF93C5FD), // Light pastel blue (accents)
    inversePrimary: Color(0xFF2563EB), // Strong button blue
    onPrimary: Color.fromARGB(255, 255, 255, 255), // Text on primary
    onBackground: Color(0xFFE5E7EB), // Main text
    onSurface: Color.fromARGB(255, 14, 84, 225),
  ),
);
