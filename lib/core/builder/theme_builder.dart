import 'package:flutter/material.dart';

// 🎨 Builder Pattern: لبناء الثيم خطوة بخطوة (ThemeData)

class ThemeBuilder {
  bool _isDark = true;
  Color _mainColor = Colors.brown;
  double _fontSize = 14;

  // خطوات مرنة (Builder Methods)
  ThemeBuilder dark(bool value) {
    _isDark = value;
    return this;
  }

  ThemeBuilder mainColor(Color color) {
    _mainColor = color;
    return this;
  }

  ThemeBuilder fontSize(double size) {
    _fontSize = size;
    return this;
  }

  // الناتج النهائي
  ThemeData build() {
    final brightness = _isDark ? Brightness.dark : Brightness.light;

    return ThemeData(
      brightness: brightness,
      colorScheme: ColorScheme.fromSeed(
        seedColor: _mainColor,
        brightness: brightness, // ✅ أضفنا هذا السطر المهم
      ),
      textTheme: TextTheme(bodyMedium: TextStyle(fontSize: _fontSize)),
    );
  }
}
