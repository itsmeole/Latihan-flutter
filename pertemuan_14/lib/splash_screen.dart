// Nama : Leonard Putra Sanjaya
// Nim : 231351073

import 'dart:async';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _progress = 0.0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    const totalMillis = 5000; // 5 seconds
    const tickMillis = 50; // update every 50ms
    final increment = tickMillis / totalMillis;

    _timer = Timer.periodic(const Duration(milliseconds: tickMillis), (t) {
      setState(() {
        _progress += increment;
        if (_progress >= 1.0) {
          _progress = 1.0;
          _timer?.cancel();
          Navigator.of(context).pushReplacementNamed('/login');
        }
      });
    }); // Timer.periodic
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: const Color.fromARGB(255, 1, 28, 76),
        child: Center(
          child: SizedBox(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Welcome to My App',
                  style: TextStyle(
                    fontSize: 32,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ), // TextStyle
                ), // Text
                const SizedBox(height: 16),
                Image.asset('image/foto.jpeg', fit: BoxFit.fitWidth),
                const SizedBox(height: 24),
                LinearProgressIndicator(
                  value: _progress,
                  color: Colors.white,
                  backgroundColor: Colors.white24,
                  minHeight: 15,
                ), // LinearProgressIndicator
              ],
            ), // Column
          ), // SizedBox
        ), // Center
      ), // Container
    ); // Scaffold
  }
}