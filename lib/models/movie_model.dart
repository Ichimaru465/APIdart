import 'dart:convert';

MovieModel movieModelFromJson(String str) =>
    MovieModel.fromJson(json.decode(str));

String movieModelToJson(MovieModel data) =>
    json.encode(data.toJson());

class MovieModel {
  MovieModel({
    required this.id,
    required this.title,
    required this.posterPath,
    required this.popularity,
    required this.release_date,
  });

  int id;
  String title;
  String posterPath;
  double popularity;
  String release_date;

  factory MovieModel.fromJson(Map<String, dynamic> json) => MovieModel(
    id: json["id"],
    title: json["title"] ?? '',
    posterPath: json["poster_path"] ?? '',
    popularity: (json["popularity"] ?? 0).toDouble(),
    release_date: json["release_date"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "poster_path": posterPath,
    "popularity": popularity,
    "release_date": release_date,
  };
}

