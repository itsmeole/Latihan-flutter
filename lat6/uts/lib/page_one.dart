import 'package:flutter/material.dart';
import 'package:uts/page_two.dart';

class PageOne extends StatelessWidget {
  const PageOne({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple[50],
      
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text("UTS Multiplatform"),
        titleTextStyle: TextStyle(
          color: Colors.white
        ),
      ),


      body: Column(
        children: <Widget>[
          Container(
            decoration: BoxDecoration(border: Border.all()),
            padding: EdgeInsets.all(8),
            margin: EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget> [
                Row(
                  children: const[
                    Text("Nama lengkap"),
                    SizedBox(width: 8),
                    Text(":"),
                    SizedBox(width: 8),
                    Text("Leonard Ganteng"),
                    SizedBox(width: 8)
                  ],
                ),
                SizedBox(height: 8),

                Row(
                  children: const[
                    Text("Nim"),
                    SizedBox(width: 8),
                    Text(":"),
                    SizedBox(width: 8),
                    Text("2514562464"),
                    SizedBox(width: 8)
                  ],
                ),
                SizedBox(height: 8),

                Row(
                  children: const[
                    Text("Kelas"),
                    SizedBox(width: 8),
                    Text(":"),
                    SizedBox(width: 8),
                    Text("Pagi B"),
                    SizedBox(width: 8)
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 10),

          ElevatedButton.icon(
            icon: const Icon(Icons.arrow_forward, size: 40, color: Colors.black),
              label: const Text('Ke Halaman Satu'),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context){
                  return PageTwo();
                }));
                }
          ),
        ],
      ),
    );
  }
}
