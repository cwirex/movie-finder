import 'package:flutter/material.dart';
import 'package:flutter_movie_finder/features/movie/presentation/providers/movie_providers.dart';
import 'package:flutter_movie_finder/features/movie/presentation/widgets/movie_search_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MovieSearchScreen extends ConsumerWidget {
  const MovieSearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final moviesState = ref.watch(movieDisplayProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Movie Finder')),
      body: Column(
        children: [
          const MovieSearchBar(),
          Expanded(
            child: moviesState.when(
              data: (movies) {
                if (movies.isEmpty) {
                  return const Center(
                    child: Text('No results found for your query.'),
                  );
                }
                return Text('Show Movie List with ${movies.length} items');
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
