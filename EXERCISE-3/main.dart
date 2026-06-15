import 'package:flutter/material.dart';
import 'ui/screens/welcome_screen.dart';
import 'ui/screens/temperature_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool showTemperatureScreen = false;

  void startApp() {
    setState(() {
      showTemperatureScreen = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: showTemperatureScreen
            ? const TemperatureScreen()
            : WelcomeScreen(onStart: startApp),
      ),
    );
  }
}
