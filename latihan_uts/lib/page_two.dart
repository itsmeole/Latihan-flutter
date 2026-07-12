import 'package:flutter/material.dart';

class PageTwo extends StatelessWidget {
  const PageTwo({super.key});
  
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
          Text("Data Barang", style: TextStyle(fontSize: 24)),
          Container(
            decoration: BoxDecoration(border: Border.all()),
            padding: EdgeInsets.all(8),
            margin: EdgeInsets.all(8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Container(
                  decoration: BoxDecoration(border: Border.all()),
                  child: Image.asset("assets/mbg.jpg"),
                  width: 100,
                  height: 100,
                ),
                SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: const [
                        Text("Nama Barang"),
                        SizedBox(width: 8),
                        Text(":"),
                        SizedBox(width: 8),
                        Text("MBG"),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: const [
                        Text("Harga"),
                        SizedBox(width: 8),
                        Text(":"),
                        SizedBox(width: 8),
                        Text("Rp15,000"),
                      ],
                    ),
                  ]
                )
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(border: Border.all()),
            padding: EdgeInsets.all(8),
            margin: EdgeInsets.all(8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Container(
                  decoration: BoxDecoration(border: Border.all()),
                  child: Image.asset("assets/velg.jpg"),
                  width: 100,
                  height: 100,
                ),
                SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: const [
                        Text("Nama Barang"),
                        SizedBox(width: 8),
                        Text(":"),
                        SizedBox(width: 8),
                        Text("velg"),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: const [
                        Text("Harga"),
                        SizedBox(width: 8),
                        Text(":"),
                        SizedBox(width: 8),
                        Text("Rp15,000,000"),
                      ],
                    ),
                  ]
                )
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(5),
            child: ElevatedButton.icon(
              icon: const Icon(Icons.arrow_back, size: 40, color: Colors.black),
              label: const Text('Ke Halaman Satu'),
              onPressed: () {
                Navigator.pop(context);
                }
            )
          ),
        ],
      ),
    );
  }
}