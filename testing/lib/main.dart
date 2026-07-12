
import 'package:flutter/material.dart';
import 'package:testing/home_page.dart';
import 'package:testing/login_screen.dart';
import 'package:testing/register_screen.dart';
import 'package:testing/splash_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowMaterialGrid: false,
      home: SplashScreen(),
      routes: {
        '/login' : (_) => LoginScreen()
      },
    );
  }
}

      // debugShowCheckedModeBanner: false,
      // home: const SplashScreen(),
      // routes: {
      //   '/login': (_) => const LoginScreen(),
      //   '/register': (_) => const RegisterScreen(),
      //   '/home': (_) => const HomePage(),
      // },
