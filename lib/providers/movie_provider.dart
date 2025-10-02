import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/movie.dart';
import '../services/movie_service.dart';

final movieServiceProvider = Provider<MovieService>((ref) {
  return MovieService();
});

// Search query state
final searchQueryProvider = StateProvider<String>((ref) => '');

// Selected genre state
final selectedGenreProvider = StateProvider<int>((ref) => 0); // 0 = All

// Popular movies provider
final popularMoviesProvider = FutureProvider<List<Movie>>((ref) async {
  final movieService = ref.watch(movieServiceProvider);
  final searchQuery = ref.watch(searchQueryProvider);
  final selectedGenre = ref.watch(selectedGenreProvider);

  // If there's a search query, search movies
  if (searchQuery.isNotEmpty) {
    return movieService.searchMovies(searchQuery);
  }

  // If a genre is selected (not "All"), filter by genre
  if (selectedGenre != 0) {
    return movieService.getMoviesByGenre(selectedGenre);
  }

  // Otherwise, show popular movies
  return movieService.getPopularMovies();
});

final selectedMovieProvider = StateProvider<Movie?>((ref) => null);