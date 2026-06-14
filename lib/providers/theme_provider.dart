import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provider class that manages the light and dark theme mode state of the application.
/// It uses SharedPreferences to persist the theme selection across application restarts.
// making a class here
// this class manages whether the app is in dark mode or light mode
class ThemeProvider with ChangeNotifier {
  // Private variable tracking whether dark mode is currently active.
  bool _isDarkMode = false;

  // Public getter to expose the dark mode state.
  bool get isDarkMode => _isDarkMode;

  /// Constructor initializes the theme state by loading the saved preference.
  ThemeProvider() {
    _loadThemeFromPrefs();
  }

  /// Public getter to return the current Material Design ThemeMode.
  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light;

  /// Toggles between light and dark themes, notifies listeners, and caches selection in local preferences.
  Future<void> toggleTheme() async {
    _isDarkMode = !_isDarkMode;
    // Notify all listening widgets to rebuild with the new theme colors.
    notifyListeners();
    
    // Save selection to persistent storage.
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', _isDarkMode);
  }

  /// Loads the saved theme selection from SharedPreferences on initialization.
  Future<void> _loadThemeFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    // Default to false (Light Mode) if no cached preference exists.
    _isDarkMode = prefs.getBool('isDarkMode') ?? false;
    notifyListeners();
  }
}
