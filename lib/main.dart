import 'package:calorie_app/models/calorie_diary_model.dart';
import 'package:calorie_app/models/page_model.dart';
import 'package:calorie_app/providers/calorie_items_provider.dart';
import 'package:calorie_app/providers/calorie_diary_provider.dart'; // Add this import
import 'package:flutter/material.dart';
import 'package:calorie_app/navigation_bar.dart';
import 'package:provider/provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CalorieDiaryModel()),
        ChangeNotifierProvider(create: (context) => PageModel()),
        ChangeNotifierProvider(create: (context) => CalorieItemsProvider()),
        ChangeNotifierProvider(create: (context) => CalorieDiaryProvider()),
      ],
      child: const CalorieApp(),
    ),
  );
}

class CalorieApp extends StatelessWidget {
  const CalorieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calorie',
      theme: ThemeData(
        colorScheme: ColorScheme(
          brightness: Brightness.light,
          primary: Colors.white,
          onPrimary: Colors.blue.shade100,
          secondary: Colors.blue.shade200,
          onSecondary: Colors.pink.shade300,
          error: Colors.red.shade300,
          onError: Colors.redAccent.shade100,
          surface: Colors.teal.shade900,
          onSurface: Colors.white70,
        ),
        cardTheme: CardThemeData(
          margin: const EdgeInsets.all(
            6,
          ), // Fixed: use const EdgeInsets instead of EdgeInsetsGeometry
          elevation: 5,
          color: Colors.teal.shade800,
        ),
      ),
      home: const Home(),
    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final pageModel = Provider.of<PageModel>(context);
    return Scaffold(
      body: pageModel.currentPage,
      bottomNavigationBar: const CustomNavigationBar(),
    );
  }
}
