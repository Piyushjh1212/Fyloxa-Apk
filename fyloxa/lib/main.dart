import 'package:flutter/material.dart';
import './widgets/login_ui_card.dart';

void main() {
  runApp(const FyloxaApp());
}

class FyloxaApp extends StatelessWidget {
  const FyloxaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // Light Theme
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
          brightness: Brightness.light,
        ),
      ),

      // Dark Theme
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
          brightness: Brightness.dark,
        ),
      ),

      // System ke hisaab se auto switch
      themeMode: ThemeMode.system,

      // Home screen
      home: const LoginCard(),
    );
  }
}