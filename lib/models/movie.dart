// lib/models/movie.dart
import '../services/tmdb_api.dart';

class Movie {
  final int id; // TMDB movie ID
  final String title;
  final String overview; // Corresponds to 'info'
  final String? posterPath; // Path to the movie poster (e.g., /abc.jpg)
  final String? backdropPath; // Path to the movie backdrop (e.g., /xyz.jpg)
  final String? releaseDate; // Release date string
  final double? voteAverage; // Average rating
  final int? runtime; // Movie length in minutes
  final List<String>? genres; // List of genre names
  final List<String>? cast; // Add cast property

  Movie({
    required this.id,
    required this.title,
    required this.overview,
    this.posterPath,
    this.backdropPath,
    this.releaseDate,
    this.voteAverage,
    this.runtime,
    this.genres,
    this.cast, // Include in constructor
  });

  // Factory constructor to create a Movie object from JSON (from TMDB API)
  factory Movie.fromJson(Map<String, dynamic> json) {
    List<String>? genresList;
    if (json['genres'] != null) {
      genresList = (json['genres'] as List)
          .map((genreJson) => genreJson['name'] as String)
          .toList();
    }

    List<String>? castList;
    if (json['credits'] != null && json['credits']['cast'] != null) {
      castList = (json['credits']['cast'] as List)
          .take(5) // Limit to top 5 cast members
          .map((castJson) => castJson['name'] as String)
          .toList();
    }

    return Movie(
      id: (json['id'] as int?) ?? 0,
      title: (json['title'] as String?) ?? 'No Title',
      overview: (json['overview'] as String?) ?? 'No Overview Available',
      posterPath: json['poster_path'] as String?,
      backdropPath: json['backdrop_path'] as String?,
      releaseDate: json['release_date'] as String?,
      voteAverage: (json['vote_average'] as num?)?.toDouble(),
      runtime: json['runtime'] as int?,
      genres: genresList,
      cast: castList, // Assign cast list
    );
  }

  // Method to convert a Movie object to a Map for storage (e.g., in SharedPreferences)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'overview': overview,
      'posterPath': posterPath,
      'backdropPath': backdropPath,
      'releaseDate': releaseDate,
      'voteAverage': voteAverage,
      'runtime': runtime,
      'genres': genres,
      'cast': cast,
      'category': 'movie', // <--- ADDED THIS LINE
    };
  }

  // Factory constructor to create a Movie object from a Map (from SharedPreferences)
  factory Movie.fromMap(Map<String, dynamic> map) {
    List<String>? genresList;
    if (map['genres'] != null) {
      genresList = List<String>.from(map['genres'] as List);
    }
    List<String>? castList;
    if (map['cast'] != null) {
      castList = List<String>.from(map['cast'] as List);
    }

    return Movie(
      id: (map['id'] as int?) ?? 0,
      title: (map['title'] as String?) ?? 'No Title',
      overview: (map['overview'] as String?) ?? 'No Overview Available',
      posterPath: map['posterPath'] as String?,
      backdropPath: map['backdropPath'] as String?,
      releaseDate: map['releaseDate'] as String?,
      voteAverage: (map['voteAverage'] as double?),
      runtime: map['runtime'] as int?,
      genres: genresList,
      cast: castList, // Assign cast list
    );
  }

  // Helper to get the full poster URL
  String get fullPosterUrl => TmdbApi.getImageUrl(posterPath);
  // Helper to get the full backdrop URL
  String get fullBackdropUrl => TmdbApi.getImageUrl(backdropPath);
}