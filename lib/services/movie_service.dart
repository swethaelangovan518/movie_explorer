import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/movie.dart';

class MovieService {
  static const String _baseUrl = 'https://api.themoviedb.org/3';
  static const String _imageBaseUrl = 'https://image.tmdb.org/t/p/w500';

  String get _apiKey => dotenv.env['TMDB_API_KEY'] ?? '';

  // Get Popular Movies
  Future<List<Movie>> getPopularMovies({int page = 1}) async {
    if (_apiKey.isEmpty) {
      throw Exception('API key not found. Please add TMDB_API_KEY to .env file');
    }

    final url = Uri.parse('$_baseUrl/movie/popular?api_key=$_apiKey&page=$page');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final movieResponse = MovieResponse.fromJson(jsonData);
        return movieResponse.results;
      } else if (response.statusCode == 401) {
        throw Exception('Invalid API key. Please check your TMDB API key in .env file');
      } else {
        throw Exception('Failed to load movies: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching movies: $e');
    }
  }

  // Search Movies
  Future<List<Movie>> searchMovies(String query, {int page = 1}) async {
    if (_apiKey.isEmpty) {
      throw Exception('API key not found. Please add TMDB_API_KEY to .env file');
    }

    if (query.isEmpty) {
      return getPopularMovies(page: page);
    }

    final url = Uri.parse(
        '$_baseUrl/search/movie?api_key=$_apiKey&query=${Uri.encodeComponent(query)}&page=$page');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final movieResponse = MovieResponse.fromJson(jsonData);
        return movieResponse.results;
      } else if (response.statusCode == 401) {
        throw Exception('Invalid API key');
      } else {
        throw Exception('Failed to search movies: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error searching movies: $e');
    }
  }

  // Get Movies by Genre
  Future<List<Movie>> getMoviesByGenre(int genreId, {int page = 1}) async {
    if (_apiKey.isEmpty) {
      throw Exception('API key not found. Please add TMDB_API_KEY to .env file');
    }

    final url = Uri.parse(
        '$_baseUrl/discover/movie?api_key=$_apiKey&with_genres=$genreId&page=$page');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final movieResponse = MovieResponse.fromJson(jsonData);
        return movieResponse.results;
      } else if (response.statusCode == 401) {
        throw Exception('Invalid API key');
      } else {
        throw Exception('Failed to load movies by genre: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching movies by genre: $e');
    }
  }

  String getPosterUrl(String? posterPath) {
    if (posterPath == null || posterPath.isEmpty) {
      return '';
    }
    return '$_imageBaseUrl$posterPath';
  }
}

// Genre Model
class Genre {
  final int id;
  final String name;

  Genre({required this.id, required this.name});
}

// Popular Genres
final List<Genre> movieGenres = [
  Genre(id: 0, name: 'All'),
  Genre(id: 28, name: 'Action'),
  Genre(id: 12, name: 'Adventure'),
  Genre(id: 16, name: 'Animation'),
  Genre(id: 35, name: 'Comedy'),
  Genre(id: 80, name: 'Crime'),
  Genre(id: 99, name: 'Documentary'),
  Genre(id: 18, name: 'Drama'),
  Genre(id: 10751, name: 'Family'),
  Genre(id: 14, name: 'Fantasy'),
  Genre(id: 36, name: 'History'),
  Genre(id: 27, name: 'Horror'),
  Genre(id: 10402, name: 'Music'),
  Genre(id: 9648, name: 'Mystery'),
  Genre(id: 10749, name: 'Romance'),
  Genre(id: 878, name: 'Sci-Fi'),
  Genre(id: 10770, name: 'TV Movie'),
  Genre(id: 53, name: 'Thriller'),
  Genre(id: 10752, name: 'War'),
  Genre(id: 37, name: 'Western'),
];