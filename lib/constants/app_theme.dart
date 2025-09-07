import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  // 🌞 Light Theme
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.white,
    primaryColor: AppColors.kPrimary,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.kCoffeeLight,
      foregroundColor: AppColors.kBlack,
      elevation: 0,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.creamBackground,
      selectedItemColor: AppColors.kBottomBarSelectedColor,
      unselectedItemColor: Color.fromARGB(255, 102, 71, 48),
    ),
    cardColor: AppColors.white,
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: AppColors.greyText),
      bodyMedium: TextStyle(color: AppColors.greyTextDark),
      bodySmall: TextStyle(color: AppColors.black54),
    ),
    dividerColor: AppColors.greyBorder,

    // ✅ Buttons
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.kPrimary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: AppColors.kPrimary),
    ),
    drawerTheme: const DrawerThemeData(
      backgroundColor: AppColors.creamBackground,
    ),
    dialogTheme: DialogThemeData(backgroundColor: Colors.white),
  );

  // 🌚 Dark Theme (كحلي)
  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF0D1B2A), // خلفية كحلي داكن
    primaryColor: AppColors.kPrimary,
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1B263B), // AppBar كحلي أفتح
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xFF1B263B),
      selectedItemColor: Color(0xFFE0A96D), // ذهبي/برونزي
      unselectedItemColor: Colors.grey,
    ),
    cardColor: const Color(0xFF415A77), // كحلي متوسط للكروت
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Colors.white),
      bodyMedium: TextStyle(color: Colors.white70),
      bodySmall: TextStyle(color: Colors.grey),
    ),
    dividerColor: const Color(0xFF778DA9),

    // ✅ Buttons
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFFE0A96D), // ذهبي
        foregroundColor: Colors.black, // عشان يبان النص
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: Colors.white),
    ),
    drawerTheme: const DrawerThemeData(backgroundColor: Color(0xFF1B263B)),
    dialogTheme: DialogThemeData(backgroundColor: Color(0xFF1B263B)),
  );
}
