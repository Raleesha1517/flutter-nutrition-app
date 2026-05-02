import 'package:flutter/material.dart';
import 'package:nutrition_app/themes/dark_mode.dart';
import 'package:nutrition_app/themes/light_mode.dart';

class ThemeProvider with ChangeNotifier {
  ThemeData _themeData = girlTheme;

  ThemeData get themeData => _themeData;

  bool get isBoyTheme => _themeData == boyTheme;

  set themeData(ThemeData themeData) {
    _themeData = themeData;
    notifyListeners();
  }

  void toggleTheme() {
    if (_themeData == girlTheme) {
      themeData = boyTheme;
    } else {
      themeData = girlTheme;
    }
  }
}
