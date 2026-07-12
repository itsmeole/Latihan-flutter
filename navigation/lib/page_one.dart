import 'package:flutter/material.dart';
import 'package:navigation/page_two.dart';

class PageOne extends StatelessWidget {
  final String pesan = 'Hello from Page One';
  const PageOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(
      backgroundColor: Colors.amber,
      title: Text('Halaman Pertama'),
    ),
    body: Center(
      child: ElevatedButton(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.send),
            // Text('Pindah screen'),
          ],
        ),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context){
            return PageTwo(pesan: pesan);
          }));
        },
      ),
    ),
    );
  }
}
