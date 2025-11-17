import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'utils/themes.dart';

void main() {
  runApp(const PetConnectApp());
}

class PetConnectApp extends StatefulWidget {
  const PetConnectApp({Key? key}) : super(key: key);

  @override
  State<PetConnectApp> createState() => _PetConnectAppState();
}

class _PetConnectAppState extends State<PetConnectApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PetConnect',
      theme: AppThemes.lightTheme,
      darkTheme: AppThemes.darkTheme,
      themeMode: _themeMode,
      debugShowCheckedModeBanner: false,
      home: LoginScreen(onThemeToggle: toggleTheme),
    );
  }
}
