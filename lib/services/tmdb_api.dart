// lib/api/tmdb_api.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

class TmdbApi {
  static const String _apiKey = 'f09089a1fca57902e6a5af6ce261b23d'; // Replace with your TMDB API key
  static const String _baseUrl = 'https://api.themoviedb.org/3';
  static const String _imageUrlBase = 'https://image.tmdb.org/t/p/w500';
  static const String _youtubeUrlBase = 'https://img.youtube.com/vi/'; // Correct YouTube thumbnail base URL

  static String getImageUrl(String? path) {
    if (path == null || path.isEmpty) {
      return '';
    }
    return '$_imageUrlBase$path';
  }

  // Corrected YouTube thumbnail URL generation
  static String getYoutubeThumbnailUrl(String youtubeKey) {
    return '$_youtubeUrlBase$youtubeKey/0.jpg'; // Example: default quality thumbnail
  }

  static Future<List<Movie>> fetchPopularMovies() async {
    final response = await http.get(Uri.parse('$_baseUrl/movie/popular?api_key=$_apiKey'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final List<dynamic> results = data['results'];
      return results.map((json) => Movie.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load popular movies: ${response.statusCode}');
    }
  }

  static Future<Movie> fetchMovieDetails(int movieId) async {
    final response = await http.get(Uri.parse('$_baseUrl/movie/$movieId?api_key=$_apiKey&append_to_response=credits,videos,images'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      return Movie.fromJson(data);
    } else {
      throw Exception('Failed to load movie details: ${response.statusCode}');
    }
  }

  static Future<List<String>> fetchMovieVideoKeys(int movieId) async {
    final response = await http.get(Uri.parse('$_baseUrl/movie/$movieId/videos?api_key=$_apiKey'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final List<dynamic> results = data['results'];
      return results
          .where((video) => video['site'] == 'YouTube' && video['type'] == 'Trailer')
          .map<String>((video) => video['key'] as String)
          .toList();
    } else {
      throw Exception('Failed to load movie videos: ${response.statusCode}');
    }
  }

  static Future<List<String>> fetchMovieCast(int movieId) async {
    final response = await http.get(Uri.parse('$_baseUrl/movie/$movieId/credits?api_key=$_apiKey'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final List<dynamic> castList = data['cast'];
      return castList
          .take(5) // Limit to top 5 cast members
          .map<String>((cast) => cast['name'] as String)
          .toList();
    } else {
      throw Exception('Failed to load movie cast: ${response.statusCode}');
    }
  }
}