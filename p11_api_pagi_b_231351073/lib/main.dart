import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:p11_api_pagi_b_231351073/album.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fetch Data Example',
      theme: ThemeData(
        primarySwatch: Colors.blue
      ),
      home: const AlbumPage()
    );
  }
}

class AlbumPage extends StatefulWidget{
  const AlbumPage({super.key});
  
  @override
  State<StatefulWidget> createState() {
    return _AlbumPageState();
  }
}

class _AlbumPageState extends State<AlbumPage>{
  late Future<Album> _futureAlbum;
  
  @override
  void initState() {
    super.initState();
    _futureAlbum = fetchAlbum();
  }

  Future<Album> fetchAlbum() async {
    final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/albums/3'));
    if (response.statusCode == 200) {
      return Album.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load');
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('fetch data example'),
      ),
      body: Center(
        child: FutureBuilder<Album>(future: _futureAlbum, builder: (context, snapshot){
          var state = snapshot.connectionState;
          if (state != ConnectionState.done) {
            return const Center(
              child: CircularProgressIndicator(
                color: Colors.red,
                strokeWidth: 10,
              ),
            );
          } else {
            if (snapshot.hasData) {
              return (Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(snapshot.data!.userId.toString()),
                  Text(snapshot.data!.id.toString()),
                  Text(snapshot.data!.title)
                ],
              ));
            } else if (snapshot.hasError) {
              return Center(child: Text("${snapshot.error}"));
            } else {
              return Text('');
            }
          }
        }),
      )
    );
  }

  
}
