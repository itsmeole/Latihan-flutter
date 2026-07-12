import 'package:flutter/material.dart';

class LayarDua extends StatelessWidget{
  const LayarDua({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text("Layar dua"),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20
        ),
        iconTheme: IconThemeData(
          color: Colors.white
        ),
      ),


      body: Center(
        child: Image.asset("assets/images.jpg", height: 800)
      ),
    );
  }
}
