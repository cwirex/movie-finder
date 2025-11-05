import 'package:flutter/material.dart';
import 'package:flutter_movie_finder/features/movie/domain/entities/movie.dart';
import 'package:flutter_movie_finder/features/movie/domain/entities/movie_details.dart';
import 'package:flutter_movie_finder/features/movie/domain/repositories/movie_repository.dart';
import 'package:flutter_movie_finder/features/movie/presentation/providers/repository_providers.dart';
import 'package:flutter_movie_finder/features/movie/presentation/screens/movie_details_screen.dart';
import 'package:flutter_movie_finder/features/movie/presentation/screens/movie_search_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:result_dart/result_dart.dart';

void main() {
  // Helper function to create the widget tree with a mocked repository
  Widget createTestableWidget(Widget child) {
    return ProviderScope(
      overrides: [
        // Override the repository provider to use our fake implementation
        movieRepositoryProvider.overrideWith((ref) => FakeMovieRepository()),
      ],
      child: MaterialApp(home: child),
    );
  }

  group('MovieSearchScreen', () {
    testWidgets('should render initial list (Top Rated)', (tester) async {
      await tester.pumpWidget(createTestableWidget(const MovieSearchScreen()));

      // 1. Initially, it's in a loading state
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      // 2. Wait for all futures to complete and the UI to rebuild
      await tester.pumpAndSettle();

      // 3. Now, verify the main components are present
      expect(find.text('Movie Finder'), findsOneWidget); // AppBar
      expect(find.byType(TextField), findsOneWidget); // Search Bar

      // 4. Verify the correct heading is shown
      expect(find.text('Top Rated Movies'), findsOneWidget);

      // 5. (The fix) Verify the ListView is now present
      expect(find.byType(ListView), findsOneWidget);

      // 6. Verify the mock movie data is displayed
      expect(find.text('Mock Movie 1'), findsOneWidget);
      expect(find.text('This is a mock movie description.'), findsOneWidget);
    });

    testWidgets('should display search results on query', (tester) async {
      await tester.pumpWidget(createTestableWidget(const MovieSearchScreen()));

      // 1. Settle initial (Top Rated) load
      await tester.pumpAndSettle();
      expect(find.text('Mock Movie 1'), findsOneWidget);

      // 2. Find search bar and enter text
      final searchBar = find.byType(TextField);
      expect(searchBar, findsOneWidget);
      await tester.enterText(searchBar, 'Search Query');

      // 3. Wait for debounce timer (500ms) [cite: 142] and the resulting state update
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle(); // Wait for search future

      // 4. Verify the heading has changed
      expect(find.text('Search Results: 1 found'), findsOneWidget);

      // 5. Verify the new search results are shown
      expect(find.text('Search Result Movie'), findsOneWidget);

      // 6. Verify the old (top-rated) results are gone
      expect(find.text('Mock Movie 1'), findsNothing);
    });

    testWidgets('should display "No results" message', (tester) async {
      await tester.pumpWidget(createTestableWidget(const MovieSearchScreen()));
      await tester.pumpAndSettle(); // Settle initial load

      // 1. Search for a query that returns an empty list
      await tester.enterText(find.byType(TextField), 'empty');
      await tester.pump(const Duration(milliseconds: 500)); // Debounce
      await tester.pumpAndSettle(); // Wait for search

      // 2. Verify the "No results" message is shown
      expect(find.text('No results found for your query.'), findsOneWidget);

      // 3. Verify the heading is correct (without a count)
      expect(find.text('Search Results'), findsOneWidget);

      // 4. Verify no list is displayed
      expect(find.byType(ListView), findsNothing);
    });

    testWidgets('should render movie details correctly', (tester) async {
      await tester.pumpWidget(
        createTestableWidget(const MovieDetailsScreen(movieId: '1')),
      );

      // 1. Verify loading state
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      // 2. Settle the future
      await tester.pumpAndSettle();

      // 3. Verify all data from mockDetails is on screen
      expect(find.text('Mock Movie Details'), findsOneWidget);
      expect(find.text('2024'), findsOneWidget);
      expect(find.text('9.0'), findsOneWidget);
      expect(find.text('This is the full plot summary.'), findsOneWidget);
      expect(find.text('Action'), findsOneWidget);
      expect(find.text('Sci-Fi'), findsOneWidget);
      expect(find.text('Director A'), findsOneWidget);
      expect(find.text('Star A'), findsOneWidget);
      expect(find.text('Star B'), findsOneWidget);
    });
  });
}

// --- Mock Data ---

final mockTopRatedMovies = [
  Movie(
    id: '1',
    title: 'Mock Movie 1',
    year: 2023,
    image: 'https://some.url/image.png',
    description: 'This is a mock movie description.',
    rating: 8.5,
  ),
];

final mockSearchResults = [
  Movie(
    id: '2',
    title: 'Search Result Movie',
    year: 2022,
    image: 'https://some.url/image2.png',
    description: 'A movie found via search.',
    rating: 7.0,
  ),
];

final mockDetails = MovieDetails(
  id: '1',
  title: 'Mock Movie Details',
  year: 2024,
  image: 'https://some.url/image.png',
  description: 'This is the full plot summary.',
  rating: 9.0,
  genres: ['Action', 'Sci-Fi'],
  directors: ['Director A'],
  stars: ['Star A', 'Star B'],
);

// --- Fake Repository ---

class FakeMovieRepository implements MovieRepository {
  @override
  Future<ResultDart<List<Movie>, Exception>> getTopRatedMovies() {
    return Future.value(Success(mockTopRatedMovies));
  }

  @override
  Future<ResultDart<MovieDetails, Exception>> getMovieDetails(String movieId) {
    if (movieId == '1') {
      return Future.value(Success(mockDetails));
    }
    return Future.value(Failure(Exception('Movie not found')));
  }

  @override
  Future<ResultDart<List<Movie>, Exception>> searchMovies(String query) {
    if (query == 'Search Query') {
      return Future.value(Success(mockSearchResults));
    }
    if (query == 'empty') {
      return Future.value(const Success([]));
    }
    return Future.value(const Success([]));
  }
}
