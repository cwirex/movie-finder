import 'package:flutter_movie_finder/features/movie/domain/entities/movie.dart';
import 'package:flutter_movie_finder/features/movie/presentation/providers/movie_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'movie_display_provider.g.dart';

/// State provider for displaying movies in the UI.
/// - It decides between showing search results or top-rated movies.
/// - It listens to [movieSearchProvider] for changes in search state.
/// - It updates its state accordingly to provide a seamless UI experience.
@riverpod
class MovieDisplay extends _$MovieDisplay {
  @override
  Future<List<Movie>> build() async {
    ref.listen(movieSearchProvider, (previous, next) async {
      // Case 1: The search has completed with results.
      if (next.hasValue && next.value != null) {
        state = AsyncData(next.value!);
      }
      // Case 2: The search has completed with no results (null).
      else if (next.hasValue && next.value == null) {
        state = ref.read(topRatedMoviesProvider);
      }
      // Case 3: The search has an error.
      else if (next.hasError) {
        state = AsyncError(next.error!, next.stackTrace!);
      }
      // Case 4: The search is LOADING (next is AsyncLoading).
      // We do NOTHING. Our state remains unchanged, preventing any flicker.
    });

    // Return the INITIAL state (the top-rated movies).
    return ref.watch(topRatedMoviesProvider.future);
  }
}
