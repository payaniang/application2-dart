import 'package:flutter/material.dart';

abstract class ThemePerso {
  static final ThemeData modeClair = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.pink,
      brightness: Brightness.light,
    ), // ColorScheme.fromSeed
    useMaterial3: true,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.pink,
      foregroundColor: Colors.white,
      centerTitle: true,
    ), // AppBarTheme
  ); // ThemeData
  static final ThemeData modeSombre = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.purple,
      brightness: Brightness.dark,
    ), // ColorScheme.fromSeed
    useMaterial3: true,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.purple,
      centerTitle: true,
    ), // AppBarTheme
  ); // ThemeData
}
