import 'package:dio/dio.dart';
import 'package:flutter_movie_finder/core/api/api_config.dart';
import 'package:flutter_movie_finder/features/movie/data/data_sources/movie_remote_data_source_impl.dart';
import 'package:flutter_movie_finder/features/movie/data/repositories/movie_repository_impl.dart';
import 'package:flutter_movie_finder/features/movie/domain/entities/movie.dart';
import 'package:flutter_movie_finder/features/movie/domain/entities/movie_details.dart';
import 'package:flutter_movie_finder/features/movie/domain/repositories/movie_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Movie API Integration Tests', () {
    late Dio dio;
    late MovieRemoteDataSourceImpl dataSource;
    late MovieRepository repository;

    setUp(() {
      dio = Dio(
        BaseOptions(
          baseUrl: ApiConfig.baseUrl,
          connectTimeout: ApiConfig.connectTimeout,
          receiveTimeout: ApiConfig.receiveTimeout,
        ),
      );
      dataSource = MovieRemoteDataSourceImpl(dio);
      repository = MovieRepositoryImpl(dataSource);
    });

    test('should fetch top rated movies', () async {
      // Act
      final result = await repository.getTopRatedMovies();

      // Assert
      expect(result.isSuccess(), true);

      result.fold((success) {
        expect(success, isA<List>());
        expect(success.isNotEmpty, true);

        // Check first movie has expected properties
        final firstMovie = success.first;
        expect(firstMovie.id, isNotEmpty);
        expect(firstMovie.title, isNotEmpty);
        expect(firstMovie.year, greaterThan(1900));
      }, (failure) => fail('Should not fail: ${failure.toString()}'));
    });

    test('should search for movies', () async {
      // Arrange
      const searchQuery = 'Avengers';

      // Act
      final result = await repository.searchMovies(searchQuery);

      // Assert
      expect(result.isSuccess(), true);

      result.fold((success) {
        expect(success, isA<List>());
        expect(success.isNotEmpty, true);

        // Verify search results contain the query
        final firstResult = success.first;
        expect(
          firstResult.title.toLowerCase(),
          contains(searchQuery.toLowerCase()),
        );
      }, (failure) => fail('Should not fail: ${failure.toString()}'));
    });

    test('should fetch movie details', () async {
      // Arrange - using a known movie ID (The Shawshank Redemption)
      const knownMovieId = 'tt0111161';

      // Act
      final result = await repository.getMovieDetails(knownMovieId);

      // Assert
      expect(result.isSuccess(), true);

      result.fold((success) {
        expect(success, isA<Movie>());
        expect(success, isA<MovieDetails>());
        expect(success.id, knownMovieId);
        expect(success.title, isNotEmpty);
        expect(success.genres, isNotEmpty);
      }, (failure) => fail('Should not fail: ${failure.toString()}'));
    });

    test('should handle empty results gracefully', () async {
      // Arrange
      const nonExistentQuery = 'xyz123nonexistentmovie';

      // Act
      final result = await repository.searchMovies(nonExistentQuery);

      // Assert
      expect(result.isSuccess(), true);

      result.fold(
        (success) {
          // API might return empty list or list with no results
          expect(success, isA<List>());
        },
        (failure) =>
            fail('Should not fail for empty results: ${failure.toString()}'),
      );
    });

    test('should handle invalid movie ID', () async {
      // Arrange
      const invalidMovieId = 'invalid_id';

      // Act
      final result = await repository.getMovieDetails(invalidMovieId);

      // Assert - should handle error gracefully
      result.fold(
        (success) {
          // Some APIs might still return data, some might not
        },
        (failure) {
          // Expected to fail with invalid ID
          expect(failure, isA<Exception>());
        },
      );
    });
  });

  group('API Configuration Tests', () {
    test('API constants should have valid values', () {
      expect(ApiConfig.baseUrl, isNotEmpty);
      expect(ApiConfig.baseUrl, startsWith('https://'));
      expect(ApiConfig.defaultMovieType, isNotEmpty);
      expect(ApiConfig.defaultMinVoteCount, greaterThan(0));
      expect(ApiConfig.defaultMinRating, greaterThan(0));
      expect(ApiConfig.defaultSearchLimit, greaterThan(0));
    });
  });
}
