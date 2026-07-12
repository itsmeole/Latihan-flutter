import 'package:flutter/material.dart';
import 'package:latihan/layar_dua.dart';

class LayarSatu extends StatelessWidget{
  const LayarSatu({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text("Layar satu"),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20
        )
      ),

      
      body: Center(
        child: TextButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context){
              return LayarDua();
            }));
          },
          child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset("assets/pigai.jpg"),
            Text("Tekan wajah pigai"),
          ])
        )
      ),
    );
  }
}