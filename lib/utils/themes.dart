import 'package:flutter/material.dart';
import 'constants.dart';

class AppThemes {
  // Light Theme
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: AppConstants.lightPrimary,
    scaffoldBackgroundColor: AppConstants.lightBackground,
    
    colorScheme: const ColorScheme.light(
      primary: AppConstants.lightPrimary,
      secondary: AppConstants.lightPrimary,
      surface: AppConstants.lightSurface,
      error: AppConstants.errorColor,
    ),
    
    appBarTheme: const AppBarTheme(
      backgroundColor: AppConstants.lightBackground,
      foregroundColor: AppConstants.lightText,
      elevation: 0,
      iconTheme: IconThemeData(color: AppConstants.lightIcon),
    ),
    
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppConstants.lightBackground,
      selectedItemColor: AppConstants.lightPrimary,
      unselectedItemColor: AppConstants.greyText,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
      showSelectedLabels: false,
      showUnselectedLabels: false,
    ),
    
    iconTheme: const IconThemeData(
      color: AppConstants.lightIcon,
    ),
    
    textTheme: const TextTheme(
      displayLarge: TextStyle(color: AppConstants.lightText, fontWeight: FontWeight.bold),
      bodyLarge: TextStyle(color: AppConstants.lightText),
      bodyMedium: TextStyle(color: AppConstants.lightText),
    ),
    
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppConstants.lightSurface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        borderSide: const BorderSide(color: AppConstants.lightPrimary, width: 2),
      ),
    ),
    
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppConstants.lightText,
        foregroundColor: AppConstants.lightBackground,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        ),
      ),
    ),
  );
  
  // Dark Theme
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: AppConstants.darkPrimary,
    scaffoldBackgroundColor: AppConstants.darkBackground,
    
    colorScheme: const ColorScheme.dark(
      primary: AppConstants.darkPrimary,
      secondary: AppConstants.darkPrimary,
      surface: AppConstants.darkSurface,
      error: AppConstants.errorColor,
    ),
    
    appBarTheme: const AppBarTheme(
      backgroundColor: AppConstants.darkBackground,
      foregroundColor: AppConstants.darkText,
      elevation: 0,
      iconTheme: IconThemeData(color: AppConstants.darkIcon),
    ),
    
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppConstants.darkBackground,
      selectedItemColor: AppConstants.darkPrimary,
      unselectedItemColor: AppConstants.greyText,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
      showSelectedLabels: false,
      showUnselectedLabels: false,
    ),
    
    iconTheme: const IconThemeData(
      color: AppConstants.darkIcon,
    ),
    
    textTheme: const TextTheme(
      displayLarge: TextStyle(color: AppConstants.darkText, fontWeight: FontWeight.bold),
      bodyLarge: TextStyle(color: AppConstants.darkText),
      bodyMedium: TextStyle(color: AppConstants.darkText),
    ),
    
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppConstants.darkSurface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        borderSide: const BorderSide(color: AppConstants.darkPrimary, width: 2),
      ),
    ),
    
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppConstants.darkText,
        foregroundColor: AppConstants.darkBackground,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        ),
      ),
    ),
  );
}
