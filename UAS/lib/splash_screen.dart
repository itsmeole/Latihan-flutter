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
    const totalMillis = 3000; // 3 seconds
    const tickMillis = 30; // update every 30ms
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
      backgroundColor: Colors.lightBlue[100],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black, width: 1.5),
                  color: Colors.transparent,
                ),
                width: double.infinity,
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'UAS FLUTTER PAGI A',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 4),
                    Text('Nama : Leonard Putra Sanjaya', style: TextStyle(fontSize: 14)),
                    Text('NIM : 231351073', style: TextStyle(fontSize: 14)),
                    Text('Kelas : Pagi A', style: TextStyle(fontSize: 14)),
                  ],
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black, width: 2),
                ),
                padding: const EdgeInsets.all(16),
                child: Image.asset('image/foto.jpeg', fit: BoxFit.contain, height: 200),
              ),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black, width: 1.5),
                ),
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Linear progress indicator', style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: _progress,
                      color: Colors.blue,
                      backgroundColor: Colors.grey[300],
                      minHeight: 10,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}