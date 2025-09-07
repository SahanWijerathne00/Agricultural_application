import 'package:flutter/material.dart';

// Light theme with better visibility for text areas
final lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: Colors.blueAccent,
  colorScheme: ColorScheme.light(
    primary: Colors.blue, // Lively primary color
    secondary: Colors.black87, // Darker color for contrast
    surface: Colors.white, // White background for most elements
    onPrimary: Colors.white, // Background color for the main screen
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white, // White background for the search bar
    hintStyle: TextStyle(color: Colors.black54),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(12),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.blueAccent),
      borderRadius: BorderRadius.circular(12),
    ),
  ),
);

// Dark theme with a deep black background for better contrast
final darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: Colors.blueGrey, // Soft, professional blue
  colorScheme: ColorScheme.dark(
    primary: Colors.black, // Black for primary for dark mode
    secondary: Colors.white70, // Light secondary color
    surface: Colors.black, // Dark surface for cards and buttons
    onPrimary: Colors.white, // Main screen background to pure black
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.black45, // Dark background for search bar
    hintStyle: TextStyle(color: Colors.white70),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.white30),
      borderRadius: BorderRadius.circular(12),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.blueAccent),
      borderRadius: BorderRadius.circular(12),
    ),
  ),
);
