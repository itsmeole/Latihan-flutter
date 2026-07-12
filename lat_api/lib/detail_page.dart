import 'package:flutter/material.dart';
import 'package:lat_api/model/artikel_model.dart';

class DetailPage extends StatelessWidget{
  final ArtikelModel artikel;
  const DetailPage({super.key, required this.artikel});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(artikel.title, style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepOrange,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(artikel.urlToImage),
            Padding(
              padding: EdgeInsets.all(10),
              child: Column(
                children: [
                  Text(artikel.description),
                  Divider(color: Colors.grey),
                  Text(
                    artikel.title,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                  Divider(color: Colors.grey),
                  Text("Date : ${artikel.publishedAt.toLocal()}"),
                  Divider(color: Colors.grey),
                  Text(
                    artikel.content,
                    style: TextStyle(color: Colors.black, fontSize: 16),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


