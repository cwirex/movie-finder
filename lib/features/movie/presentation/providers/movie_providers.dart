import 'package:flutter_movie_finder/core/error/result_extension.dart';
import 'package:flutter_movie_finder/features/movie/domain/entities/movie.dart';
import 'package:flutter_movie_finder/features/movie/domain/entities/movie_details.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'repository_providers.dart'; // Import the repository provider

part 'movie_providers.g.dart';

/// State provider for the list of top-rated movies.
/// It automatically fetches the data on first read.
@riverpod
class TopRatedMovies extends _$TopRatedMovies {
  @override
  Future<List<Movie>> build() async {
    // Get the repository
    final repository = ref.watch(movieRepositoryProvider);

    // Fetch data. We get an AsyncResult (Result<List<Movie>, Exception>)
    final result = await repository.getTopRatedMovies();

    // Translate the Result into an AsyncValue state by returning or throwing
    return result.unwrap();
  }
}

/// State provider for a single movie's details.
/// It uses `.family` to accept a movieId as a parameter.
@riverpod
class MovieDetailsData extends _$MovieDetailsData {
  @override
  Future<MovieDetails> build(String movieId) async {
    final repository = ref.watch(movieRepositoryProvider);

    // Get the Result from the repository
    final result = await repository.getMovieDetails(movieId);

    // Translate the Result into an AsyncValue state by returning or throwing
    return result.unwrap();
  }
}

/// State provider for movie search results.
/// This notifier does not fetch anything on build.
@riverpod
class MovieSearch extends _$MovieSearch {
  @override
  Future<List<Movie>> build() async {
    // Return an empty list as the initial state (No API call)
    return [];
  }

  /// Public method to be called from the UI (e.g., from the search bar).
  Future<void> searchMovies(String query) async {
    // Handle empty query - reset to initial state
    if (query.isEmpty) {
      state = const AsyncValue.data([]);
      return;
    }

    // Set state to loading while we fetch
    state = const AsyncValue.loading();
    final repository = ref.read(movieRepositoryProvider);

    // Use AsyncValue.guard for automatic error handling
    state = await AsyncValue.guard(() async {
      final result = await repository.searchMovies(query);
      return result.unwrap(); // Throws on failure, returns data on success
    });
  }
}
