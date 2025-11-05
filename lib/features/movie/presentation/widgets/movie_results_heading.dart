import 'package:flutter/material.dart';
import 'package:flutter_movie_finder/features/movie/presentation/providers/movie_providers.dart'; // Import if needed
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A widget that displays the appropriate title based on the search state.
class MovieResultsHeading extends ConsumerWidget {
  const MovieResultsHeading({super.key});

  // Determine the heading text based on search state
  String _getHeadingText(WidgetRef ref) {
    final searchState = ref.watch(movieSearchProvider);

    // If there are search results, show the count
    if (searchState.hasValue && searchState.value != null) {
      final results = searchState.value!;
      // Show count if results are not empty
      if (results.isNotEmpty) {
        return 'Search Results: ${results.length} found';
      }
      // Show generic search results if empty
      return 'Search Results';
    }

    return 'Top Rated Movies'; // Default to top-rated movies heading
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final headingText = _getHeadingText(ref);
    final theme = Theme.of(context);
    final color = theme.colorScheme.primary;

    return Text(
      headingText,
      style: theme.textTheme.headlineSmall?.copyWith(color: color),
    );
  }
}
