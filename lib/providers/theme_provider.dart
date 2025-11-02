import 'package:flutter/material.dart';
import '../utils/shared_pref_helper.dart'; // Dari providers/ ke utils/

class ThemeProvider extends ChangeNotifier {
  final SharedPrefHelper _prefHelper = SharedPrefHelper();
  ThemeMode _themeMode = ThemeMode.system;
  ThemeMode get themeMode => _themeMode;

  ThemeProvider() {
    _loadThemeMode();
  }

  Future<void> _loadThemeMode() async {
    _themeMode = await _prefHelper.loadThemeMode();
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) async {
    if (_themeMode != mode) {
      _themeMode = mode;
      await _prefHelper.saveThemeMode(mode);
      notifyListeners();
    }
  }
}
