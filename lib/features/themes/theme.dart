import 'package:flutter/material.dart';

/// OQ rejim ranglari
ThemeData lightMode = ThemeData(
  brightness: Brightness.light,
  colorScheme: ColorScheme.light(
    background: Color.fromARGB(255, 0, 0, 0),
    primary: Color.fromARGB(255, 6, 103, 1),
    secondary: Color.fromARGB(255, 0, 131, 9),
    error: Color.fromRGBO(243, 37, 1, 1),
    onPrimary: Color.fromARGB(255, 255, 211, 0),
    onSecondary: Color.fromARGB(220, 4, 21, 0),
    primaryContainer: Colors.white,
    secondaryContainer: Colors.white38,
    surface: Color(0xFF0A0A0A),
    surfaceVariant: Color(0xFF0F2F0F),
  ),
);

/// QORA rejim raglari
ThemeData darkMode = ThemeData(
  brightness: Brightness.dark,
  colorScheme: ColorScheme.dark(
    background: Color.fromARGB(255, 0, 0, 0),
    primary: Color.fromARGB(255, 6, 103, 1),
    secondary: Color.fromARGB(255, 0, 131, 9),
    error: Color.fromRGBO(243, 37, 1, 1),
    onPrimary: Color.fromARGB(255, 255, 211, 0),
    onSecondary: Color.fromARGB(220, 4, 21, 0),
    primaryContainer: Colors.white,
    secondaryContainer: Colors.white38,
    surface: Color(0xFF0A0A0A),
    surfaceVariant: Color(0xFF0F2F0F),
  ),
);
