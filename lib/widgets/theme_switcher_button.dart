import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/theme_manager.dart'; // Import your ThemeManager

class ThemeSwitcherButton extends StatelessWidget {
  const ThemeSwitcherButton({super.key});

  @override
  Widget build(BuildContext context) {
    // Listen to the theme manager
    final themeManager = Provider.of<ThemeManager>(context);
    final isDark = themeManager.themeMode == ThemeMode.dark;

    return IconButton(
      icon: Icon(
        // Show the sun icon for light mode, moon for dark
        isDark ? Icons.light_mode : Icons.dark_mode,
        color: Theme.of(context).appBarTheme.foregroundColor, // Use theme color for icon
      ),
      onPressed: themeManager.toggleTheme, // Toggle the theme on press
    );
  }
}