import 'package:flutter/material.dart';

final _light = ColorScheme.fromSeed(
  seedColor: const Color(0xFF00C2A8), // xanh ngọc tươi
  brightness: Brightness.light,
);

final _dark = ColorScheme.fromSeed(
  seedColor: const Color(0xFF00C2A8),
  brightness: Brightness.dark,
);

class AppTheme {
  static ThemeData light = ThemeData(
    useMaterial3: true,
    colorScheme: _light,
    appBarTheme: const AppBarTheme(centerTitle: true),
    scaffoldBackgroundColor: _light.surface,
    cardTheme: const CardThemeData(
      // <-- sửa ở đây
      margin: EdgeInsets.zero,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      indicatorShape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      labelTextStyle: WidgetStatePropertyAll(
        const TextStyle(fontWeight: FontWeight.w600),
      ),
    ),
  );

  static ThemeData dark = ThemeData(
    useMaterial3: true,
    colorScheme: _dark,
    appBarTheme: const AppBarTheme(centerTitle: true),
    scaffoldBackgroundColor: _dark.surface,
    cardTheme: const CardThemeData(
      // <-- và đây
      margin: EdgeInsets.zero,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      indicatorShape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      labelTextStyle: WidgetStatePropertyAll(
        const TextStyle(fontWeight: FontWeight.w600),
      ),
    ),
  );
}
