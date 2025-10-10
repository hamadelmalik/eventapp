import 'package:flutter/material.dart';

class AppProvider extends ChangeNotifier {
  String currentLanguage = "en";
  ThemeMode currentTheme = ThemeMode.light;

  void changeLanguage(String newLanguage) {
    if (currentLanguage == newLanguage) return;
    {
      currentLanguage = newLanguage;
      notifyListeners();
    }
  }

  ///////themefunction/////////
  void changeTheme(ThemeMode newTheme) {
    if (currentTheme == newTheme) return;
    {
      currentTheme = newTheme;
      notifyListeners();
    }
  }

  bool isDark() {
    return currentTheme == ThemeMode.dark;
  }
}
