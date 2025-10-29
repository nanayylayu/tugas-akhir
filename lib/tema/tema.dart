import 'package:flutter/material.dart';

final temaAplikasi = ThemeData(
  primaryColor: const Color(0xFF551118),
  scaffoldBackgroundColor: const Color(0xFFFFF9EE),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFFFFF9EE),
    foregroundColor: Color(0xFF551118),
    elevation: 0,
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: Color(0xFF551118),
  ),
  colorScheme: ColorScheme.fromSwatch().copyWith(secondary: const Color(0xFFD6B26E)),
  textTheme: const TextTheme(bodyLarge: TextStyle(color: Color(0xFF551118))),
);
