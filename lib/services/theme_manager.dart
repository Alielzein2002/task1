import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Manages the app's theme mode using ChangeNotifier.
class ThemeManager with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system; // The current theme mode (system, light, or dark).

  ThemeMode get themeMode => _themeMode; // Provides access to the theme mode.

  ThemeManager() {
    _loadThemeMode(); // Loads the saved theme when the manager is created.
  }

  // Toggles between light and dark themes.
  void toggleTheme() async {
    _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners(); // Notifies widgets to rebuild with the new theme.
    _saveThemeMode(_themeMode); // Saves the new theme mode to storage.
  }

  // Loads the theme mode from SharedPreferences.
  void _loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final savedTheme = prefs.getString('themeMode');
    if (savedTheme != null) {
      _themeMode = savedTheme == 'dark' ? ThemeMode.dark : ThemeMode.light;
      notifyListeners();
    }
  }

  // Saves the theme mode to SharedPreferences.
  void _saveThemeMode(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('themeMode', mode == ThemeMode.dark ? 'dark' : 'light');
  }
}