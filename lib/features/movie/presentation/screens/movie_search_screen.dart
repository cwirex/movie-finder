import 'package:flutter/material.dart';
import 'package:flutter_movie_finder/features/movie/presentation/providers/movie_display_provider.dart';
import 'package:flutter_movie_finder/features/movie/presentation/providers/movie_providers.dart';
import 'package:flutter_movie_finder/features/movie/presentation/screens/movie_details_screen.dart';
import 'package:flutter_movie_finder/features/movie/presentation/widgets/movie_list_tile.dart';
import 'package:flutter_movie_finder/features/movie/presentation/widgets/movie_results_heading.dart';
import 'package:flutter_movie_finder/features/movie/presentation/widgets/movie_search_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A screen that allows users to search for movies and displays
/// the search results in a list. Tapping on a movie navigates to its details screen.
class MovieSearchScreen extends ConsumerWidget {
  const MovieSearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final moviesState = ref.watch(movieDisplayProvider);
    final searchState = ref.watch(movieSearchProvider);

    // Build the main UI
    return Scaffold(
      appBar: AppBar(title: const Text('Movie Finder')),
      body: Column(
        children: [
          // Search bar
          const Padding(padding: EdgeInsets.all(16.0), child: MovieSearchBar()),

          // Heading for results
          const MovieResultsHeading(),
          const SizedBox(height: 4.0),

          // Movie list
          Expanded(
            child: moviesState.when(
              data: (movies) {
                // Handle empty search results
                if (movies.isEmpty &&
                    searchState.hasValue &&
                    searchState.value != null) {
                  return const Center(
                    child: Text('No results found for your query.'),
                  );
                }

                // Display list of movies (if any)
                return ListView.builder(
                  padding: const EdgeInsets.all(16.0),
                  itemCount: movies.length,
                  itemBuilder: (context, index) {
                    final movie = movies[index];

                    // Movie list tile with navigation to details screen
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: MovieListTile(
                        movie: movie,
                        onTap: () {
                          // Navigate to the details screen on tap
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) =>
                                  MovieDetailsScreen(movieId: movie.id),
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) =>
                  Center(child: Text('An error occurred: $error')),
            ),
          ),
        ],
      ),
    );
  }
}
