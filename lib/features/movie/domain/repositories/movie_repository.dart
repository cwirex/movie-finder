import 'package:flutter_movie_finder/features/movie/domain/entities/movie.dart';
import 'package:flutter_movie_finder/features/movie/domain/entities/movie_details.dart';
import 'package:result_dart/result_dart.dart';

/// Repository interface for movie-related operations.
/// - Returns AsyncResult wrapping domain entities.
/// - Defines methods for fetching top-rated movies, searching movies,
///   and getting detailed movie information.
abstract interface class MovieRepository {
  AsyncResult<List<Movie>> getTopRatedMovies();
  AsyncResult<List<Movie>> searchMovies(String query);
  AsyncResult<MovieDetails> getMovieDetails(String movieId);
}
