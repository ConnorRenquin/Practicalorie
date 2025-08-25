import 'package:calorie_app/homepage.dart';
import 'package:flutter/material.dart';
import 'package:calorie_app/navigation_bar.dart';

void main() {
  runApp(CalorieApp());
}

class CalorieApp extends StatelessWidget {
  const CalorieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calorie',
      theme: ThemeData(
        colorScheme: ColorScheme(
          brightness: Brightness.dark,
          primary: Colors.white,
          onPrimary: Colors.white,
          secondary: Colors.white10,
          onSecondary: Colors.white12,
          error: Colors.red,
          onError: Colors.redAccent,
          surface: Colors.black,
          onSurface: Colors.white,
        ),
        cardTheme: CardThemeData(elevation: 2, color: Colors.deepOrange),
      ),
      home: Home(),
    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Homepage(),
      bottomNavigationBar: CustomNavigationBar(),
    );
  }
}
