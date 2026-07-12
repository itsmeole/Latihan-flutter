import 'dart:convert';

List<ArtikelModel> parseArticles(String? json){
  if (json == null) {
    return [];
  }
  final parsed = jsonDecode(json);
  return (parsed as List)
      .map((json) => ArtikelModel.fromJson(json))
      .cast<ArtikelModel>()
      .toList();
}

class ArtikelModel {
    String author;
    String title;
    String description;
    String url;
    String urlToImage;
    DateTime publishedAt;
    String content;

    ArtikelModel({
        required this.author,
        required this.title,
        required this.description,
        required this.url,
        required this.urlToImage,
        required this.publishedAt,
        required this.content,
    });

    factory ArtikelModel.fromJson(Map<String, dynamic> json) => ArtikelModel(
        author: json["author"],
        title: json["title"],
        description: json["description"],
        url: json["url"],
        urlToImage: json["urlToImage"],
        publishedAt: DateTime.parse(json["publishedAt"]),
        content: json["content"],
    );

    Map<String, dynamic> toJson() => {
        "author": author,
        "title": title,
        "description": description,
        "url": url,
        "urlToImage": urlToImage,
        "publishedAt": publishedAt.toIso8601String(),
        "content": content,
    };
}