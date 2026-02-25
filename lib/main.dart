import 'package:flutter/material.dart';
import 'package:hm7/feature/home/presentation/mainapp.dart';

void main() {
  runApp(const ThemeProviderApp());
}

class ThemeProviderApp extends StatefulWidget {
  const ThemeProviderApp({super.key});

  @override
  State<ThemeProviderApp> createState() => _ThemeProviderAppState();
}

class _ThemeProviderAppState extends State<ThemeProviderApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Theme App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      themeMode: _themeMode,
      home: MainApp(
        isDarkMode: _themeMode == ThemeMode.dark,
        onThemeChanged: _toggleTheme,
      ),
    );
  }
}

