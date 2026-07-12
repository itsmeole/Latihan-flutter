// Nama : Leonard Putra Sanjaya
// Nim : 231351073

import 'package:flutter/material.dart';
import 'package:pertemuan_14/login_screen.dart';
import 'package:pertemuan_14/register_screen.dart';
import 'package:pertemuan_14/splash_screen.dart';
import 'package:pertemuan_14/home_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
      routes: {
        '/login': (_) => const LoginScreen(),
        '/register': (_) => const RegisterScreen(),
        '/home': (_) => const HomePage(),
      },
    );
  }
}
