/*
    Nim  : 231351073
    Nama : Leonard Putra Sanjaya
*/

import 'package:flutter/material.dart';
import 'package:tugas_input/formulir.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Formulir()
    );
  }
}
