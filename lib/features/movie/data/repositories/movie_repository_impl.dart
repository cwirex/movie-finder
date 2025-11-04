import 'package:dio/dio.dart';
import 'package:flutter_movie_finder/features/movie/data/data_sources/movie_remote_data_source.dart';
import 'package:flutter_movie_finder/features/movie/data/mappers/api_to_entity_mapper.dart';
import 'package:flutter_movie_finder/features/movie/domain/entities/movie.dart';
import 'package:flutter_movie_finder/features/movie/domain/entities/movie_details.dart';
import 'package:flutter_movie_finder/features/movie/domain/repositories/movie_repository.dart';
import 'package:result_dart/result_dart.dart';

/// Implementation of [MovieRepository].
/// - Handles fetching movie data from remote data source
///   and mapping it to domain entities.
/// - Handles error scenarios and returns appropriate results.
/// - Uses Dio for HTTP requests.
class MovieRepositoryImpl implements MovieRepository {
  final MovieRemoteDataSource _dataSource;

  MovieRepositoryImpl(this._dataSource);

  @override
  AsyncResult<MovieDetails> getMovieDetails(String movieId) async {
    try {
      // Fetch data from remote data source
      final response = await _dataSource.getMovieDetails(movieId);

      // Map API model to domain entity
      final movie = ApiToEntityMapper.toMovieDetails(response);

      return Success(movie);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        return Failure(
          Exception('Connection timed out. Please try again later.'),
        );
      } else {
        return Failure(
          Exception('Server error occured. Please try again later.'),
        );
      }
    } catch (e) {
      return Failure(
        Exception('An unexpected error occurred. Please try again later.'),
      );
    }
  }

  @override
  AsyncResult<List<Movie>> getTopRatedMovies() async {
    try {
      // Fetch data from remote data source
      final response = await _dataSource.getTopRatedMovies();

      // Map API models to domain entities
      final movies = ApiToEntityMapper.toMovieList(response.titles);

      return Success(movies);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        return Failure(
          Exception('Connection timed out. Please try again later.'),
        );
      } else {
        return Failure(
          Exception('Server error occured. Please try again later.'),
        );
      }
    } catch (e) {
      return Failure(
        Exception('An unexpected error occurred. Please try again later.'),
      );
    }
  }

  @override
  AsyncResult<List<Movie>> searchMovies(String query) async {
    try {
      // Fetch data from remote data source
      final response = await _dataSource.searchMovies(query);

      // Map API models to domain entities
      final movies = ApiToEntityMapper.toMovieList(response.titles);

      return Success(movies);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        return Failure(
          Exception('Connection timed out. Please try again later.'),
        );
      } else {
        return Failure(
          Exception('Server error occured. Please try again later.'),
        );
      }
    } catch (e) {
      return Failure(
        Exception('An unexpected error occurred. Please try again later.'),
      );
    }
  }
}
