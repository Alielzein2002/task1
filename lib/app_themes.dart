// lib/main.dart (or your theme definition file)
import 'package:flutter/material.dart';

// Use a consistent color for the app's primary accent
const Color kRedAccent = Color(0xFFE50914);

// The light theme for the app
final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light, // Specifies a light color scheme.
  primaryColor: kRedAccent, // Sets the main accent color.
  // REFAC: Define ColorScheme to control onPrimary color for button text/icons.
  colorScheme: const ColorScheme.light(
    primary: kRedAccent,
    onPrimary: Colors.black, // <-- Text/icons on primary-colored elements (like ElevatedButtons) will be BLACK.
    secondary: kRedAccent, // Keeping secondary as kRedAccent as it was used in some places.
    error: Colors.red, // Explicitly define error color for consistency.
  ),
  scaffoldBackgroundColor: Colors.white, // The background color for most screens.
  appBarTheme: const AppBarTheme( // Defines the style for app bars.
    backgroundColor: Colors.white,
    foregroundColor: Colors.black, // This controls default icon color in AppBar.
    elevation: 0,
    centerTitle: true,
    // REFAC: Set titleTextStyle to explicitly use black for light theme.
    titleTextStyle: TextStyle(
      color: Colors.black, // Ensure AppBar title is black
      fontWeight: FontWeight.w600,
      fontSize: 32,
      fontFamily: 'Garamond',
    ),
  ),
  cardColor: Colors.grey.shade100, // The color for cards and containers.
  textTheme: const TextTheme( // Defines the default text styles.
    bodyLarge: TextStyle(color: Colors.black),
    bodyMedium: TextStyle(color: Colors.black54),
    titleLarge: TextStyle(color: kRedAccent, fontWeight: FontWeight.bold),
  ),
  iconTheme: const IconThemeData(color: Colors.black), // Defines the default icon color.
  elevatedButtonTheme: ElevatedButtonThemeData( // Defines the style for ElevatedButtons.
    style: ElevatedButton.styleFrom(
      backgroundColor: kRedAccent,
      foregroundColor: Colors.white, // This is overridden by CustomElevatedButton's logic.
    ),
  ),
);

// The dark theme for the app, based on your current design
final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark, // Specifies a dark color scheme.
  primaryColor: kRedAccent, // Sets the main accent color.
  // REFAC: Define ColorScheme for dark theme.
  colorScheme: const ColorScheme.dark(
    primary: kRedAccent,
    onPrimary: Colors.white, // <-- Text/icons on primary-colored elements will be WHITE.
    secondary: kRedAccent, // Keeping secondary as kRedAccent.
    error: Colors.red, // Explicitly define error color for consistency.
  ),
  scaffoldBackgroundColor: Colors.black, // The background color for most screens.
  appBarTheme: const AppBarTheme( // Defines the style for app bars.
    backgroundColor: Colors.black,
    foregroundColor: Colors.white, // This controls default icon color in AppBar.
    elevation: 0,
    centerTitle: true,
    // REFAC: Set titleTextStyle to explicitly use white for dark theme.
    titleTextStyle: TextStyle(
      color: Colors.white, // Ensure AppBar title is white
      fontWeight: FontWeight.w600,
      fontSize: 32,
      fontFamily: 'Garamond',
    ),
  ),
  cardColor: Colors.white.withOpacity(0.08), // The color for cards and containers.
  textTheme: const TextTheme( // Defines the default text styles.
    bodyLarge: TextStyle(color: Colors.white),
    bodyMedium: TextStyle(color: Colors.white70),
    titleLarge: TextStyle(color: kRedAccent, fontWeight: FontWeight.bold),
  ),
  iconTheme: const IconThemeData(color: Colors.white), // Defines the default icon color.
  elevatedButtonTheme: ElevatedButtonThemeData( // Defines the style for ElevatedButtons.
    style: ElevatedButton.styleFrom(
      backgroundColor: kRedAccent,
      foregroundColor: Colors.white, // This is overridden by CustomElevatedButton's logic.
    ),
  ),
);