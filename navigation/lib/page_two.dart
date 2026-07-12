import 'package:flutter/material.dart';

class PageTwo extends StatelessWidget {
  final String pesan;
  const PageTwo({required this.pesan, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text('Halaman Kedua'),
      ),
      body: Center(
        // child: OutlinedButton(
        //   child: const Text('Kembali'),
        //   onPressed: (){
        //     Navigator.pop(context);}
        //   ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(pesan),
            OutlinedButton(
              child: Column(
                children: [
                  Icon(Icons.arrow_back),
                  // Text('Kembali'),
                ],
              ),
              onPressed: (){
                Navigator.pop(context);
              },)
          ],
        ),
      ),
    );
  }
}