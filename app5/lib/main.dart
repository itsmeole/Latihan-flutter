import 'package:flutter/material.dart';

void main() {
  runApp(Latihan5());
}

class Latihan5 extends StatelessWidget{
  const Latihan5({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Mypage());
  }
}

class Mypage extends StatelessWidget{
  const Mypage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('latihan 5'),backgroundColor: Colors.blue),
      body: Text("ini adalah body text")
    );
  }
}


