import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get theme => ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF2B2161),
        scaffoldBackgroundColor: const Color(0xFF1E1E1E),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E1E1E),
          elevation: 0,
          centerTitle: true,
        ),
        iconTheme: const IconThemeData(color: green, size: 24),
        textTheme: const TextTheme(
          displayLarge: TextStyle(color: white, fontWeight: FontWeight.bold),
          bodyLarge: TextStyle(color: white),
          bodyMedium: TextStyle(color: Colors.white70),
          titleMedium: TextStyle(color: white), // For text fields
        ),
      );
  static const Color white = Colors.white;
  static const Color green = Color(0xFF00BFA5); // Tealish green
  
  static Color g(double opacity) => Colors.grey.withOpacity(opacity);
}
