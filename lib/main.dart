import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

// main : le premier code exécuté. runApp lance l'application.
void main() => runApp(const SuiviEauApp());

class SuiviEauApp extends StatelessWidget {
  const SuiviEauApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(                    // configure l'app (titre, thème, premier écran)
      title: 'Suivi Eau',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const LoginScreen(),           // le premier écran affiché
    );
  }
}
