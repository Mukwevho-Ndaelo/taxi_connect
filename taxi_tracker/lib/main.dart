import 'package:flutter/material.dart';
import 'Screens/login_screen.dart';

void main() {
  runApp(const TaxiTrackerApp());
}

class TaxiTrackerApp extends StatefulWidget {
  const TaxiTrackerApp({super.key});

  @override
  State<TaxiTrackerApp> createState() => _TaxiTrackerAppState();
}

class _TaxiTrackerAppState extends State<TaxiTrackerApp> {
ThemeMode myThemeMode = ThemeMode.light;

void changeThemeMode(bool isLight) {
  setState(() {
    myThemeMode = isLight
        ? ThemeMode.dark
        : ThemeMode.light;
  });
}

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.teal,
        useMaterial3: true,
        brightness: Brightness.light,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF00796B),
          foregroundColor: Colors.white,
        ),
      ),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.teal,
        useMaterial3: true,
        brightness: Brightness.dark,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF263238),
          foregroundColor: Colors.white,
        ),
      ),
      themeMode: myThemeMode,
      home: LoginScreen(changeThemeMode: changeThemeMode),
    );
  }
}
