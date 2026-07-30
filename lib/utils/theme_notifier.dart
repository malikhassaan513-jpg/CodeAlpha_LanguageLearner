import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import 'constants.dart';

class ThemeNotifier extends ChangeNotifier {
  ThemeMode _themeMode;

  ThemeNotifier() : _themeMode = StorageService.getTheme() == 'dark' ? ThemeMode.dark : ThemeMode.light;

  ThemeMode get themeMode => _themeMode;

  void toggle() {
    _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    StorageService.setTheme(_themeMode == ThemeMode.dark ? 'dark' : 'light');
    notifyListeners();
  }

  bool get isDark => _themeMode == ThemeMode.dark;
}
