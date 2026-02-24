import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: Colors.black,
      // Define a color scheme for better component theming.
      colorScheme: const ColorScheme.dark(
        primary: Colors.white,
        secondary: Colors.amber,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: false,
        // FIX: Use 'titleTextStyle' to define the style for the AppBar's title.
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 25,
        ),
        // This correctly styles icons like the back button or action icons.
        iconTheme: IconThemeData(color: Colors.white),
      ),
      // Set the default icon theme for the rest of the app.
      iconTheme: const IconThemeData(
        color: Colors.white,
      ),
    );
  }
}
