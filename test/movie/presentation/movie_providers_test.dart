import 'package:flutter_movie_finder/features/movie/domain/entities/movie.dart';
import 'package:flutter_movie_finder/features/movie/domain/entities/movie_details.dart';
import 'package:flutter_movie_finder/features/movie/domain/repositories/movie_repository.dart';
import 'package:flutter_movie_finder/features/movie/presentation/providers/movie_providers.dart';
import 'package:flutter_movie_finder/features/movie/presentation/providers/repository_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

// Mock repository
class MockMovieRepository extends Mock implements MovieRepository {}

void main() {
  late MockMovieRepository mockRepository;
  late ProviderContainer container;

  setUp(() {
    mockRepository = MockMovieRepository();
    container = ProviderContainer(
      overrides: [
        movieRepositoryProvider.overrideWith((ref) => mockRepository),
      ],
    );
  });

  tearDown(() {
    container.dispose();
  });

  group('TopRatedMoviesProvider', () {
    final mockMovies = [
      Movie(
        id: '1',
        title: 'Test Movie 1',
        year: 2023,
        rating: 8.5,
        description: 'Test description 1',
        image: 'https://example.com/poster1.jpg',
      ),
      Movie(
        id: '2',
        title: 'Test Movie 2',
        year: 2023,
        rating: 8.0,
        description: 'Test description 2',
        image: 'https://example.com/poster2.jpg',
      ),
    ];

    test('should load top rated movies successfully', () async {
      // Arrange
      when(
        () => mockRepository.getTopRatedMovies(),
      ).thenAnswer((_) async => Success(mockMovies));

      // Act
      final result = await container.read(topRatedMoviesProvider.future);

      // Assert
      expect(result, equals(mockMovies));
      verify(() => mockRepository.getTopRatedMovies()).called(1);
    });
  });

  group('MovieDetailsDataProvider', () {
    const testMovieId = 'tt1234567';
    final mockMovieDetails = MovieDetails(
      id: testMovieId,
      title: 'Test Movie Details',
      year: 2023,
      rating: 8.5,
      description: 'Detailed test description',
      image: 'https://example.com/poster.jpg',
      genres: ['Action', 'Drama'],
      directors: ['Test Director'],
      stars: ['Actor 1', 'Actor 2'],
    );

    test('should load movie details successfully', () async {
      // Arrange
      when(
        () => mockRepository.getMovieDetails(testMovieId),
      ).thenAnswer((_) async => Success(mockMovieDetails));

      // Act
      final result = await container.read(
        movieDetailsDataProvider(testMovieId).future,
      );

      // Assert
      expect(result, equals(mockMovieDetails));
      verify(() => mockRepository.getMovieDetails(testMovieId)).called(1);
    });
  });

  group('MovieSearchProvider', () {
    final mockSearchResults = [
      Movie(
        id: '1',
        title: 'Search Result 1',
        year: 2023,
        rating: 7.5,
        description: 'Search result description 1',
        image: 'https://example.com/search1.jpg',
      ),
    ];

    test('should initialize with empty list', () async {
      // Act
      final result = await container.read(movieSearchProvider.future);

      // Assert
      expect(result, isEmpty);
    });

    test('should search movies successfully', () async {
      // Arrange
      const query = 'test query';
      when(
        () => mockRepository.searchMovies(query),
      ).thenAnswer((_) async => Success(mockSearchResults));

      // Act
      final notifier = container.read(movieSearchProvider.notifier);
      await notifier.searchMovies(query);

      // Assert
      final state = container.read(movieSearchProvider);
      expect(state.value, equals(mockSearchResults));
      verify(() => mockRepository.searchMovies(query)).called(1);
    });

    test('should handle empty query by resetting to empty list', () async {
      // Act
      final notifier = container.read(movieSearchProvider.notifier);
      await notifier.searchMovies('');

      // Assert
      final state = container.read(movieSearchProvider);
      expect(state.value, isEmpty);
      verifyNever(() => mockRepository.searchMovies(any()));
    });

    test('should handle search errors gracefully', () async {
      // Arrange
      const query = 'test query';
      final exception = Exception('Search failed');
      when(
        () => mockRepository.searchMovies(query),
      ).thenAnswer((_) async => Failure(exception));

      // Act
      final notifier = container.read(movieSearchProvider.notifier);
      await notifier.searchMovies(query);

      // Assert
      final state = container.read(movieSearchProvider);
      expect(state.hasError, isTrue);
      expect(state.error, equals(exception));
    });
  });
}
