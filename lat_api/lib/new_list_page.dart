import 'package:flutter/material.dart';
import 'package:lat_api/detail_page.dart';
import 'package:lat_api/model/artikel_model.dart';

class NewListPage extends StatelessWidget{
  const NewListPage({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("News Application", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepOrange,
        ),
      body: FutureBuilder(
        future: DefaultAssetBundle.of(
          context,
        ).loadString('assets/artikel.json'),
        builder: (context, snapshot) {
          final List<ArtikelModel> artikel = parseArticles(snapshot.data);
          return ListView.builder(
            itemCount: artikel.length,
            itemBuilder: (context, index) {
              return _buildArticleItem(context, artikel[index]);
            },
          );
        },
      ),
    );
  }
  
  Widget _buildArticleItem(BuildContext context, ArtikelModel artikel) {
    return  ListTile(
      contentPadding: const EdgeInsets.all(8.0),
      leading: ClipRRect(
        borderRadius: BorderRadiusGeometry.circular(4.0),
        child: SizedBox(
          width: 100,
          height: 100,
          child: Image.network(
            artikel.urlToImage,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null){
                return child;
              }
              return Container(
                color: Colors.grey[300],
                child: const Center(
                  child: SizedBox(
                    width: 30,
                    height: 30,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              );
            },
            errorBuilder: (ctx, error, _) => Container(
              color: Colors.grey[300],
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const[
                  Icon(Icons.broken_image, color: Colors.grey),
                  SizedBox(height: 4),
                  Text("No image", style: TextStyle(fontSize: 10, color: Colors.grey)),
                ],
              ),
            ),
            cacheWidth: 150,
            cacheHeight: 150,
          ),
        ),
      ),
      title: Text(artikel.title, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: Text(
        artikel.author,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      isThreeLine: true,
      onTap: (){
        Navigator.push(
          context, MaterialPageRoute(builder: (context) => DetailPage(artikel: artikel))
        );
      },
    );
  }
}
