// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_display_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// State provider for displaying movies in the UI.
/// - It decides between showing search results or top-rated movies.
/// - It listens to [movieSearchProvider] for changes in search state.
/// - It updates its state accordingly to provide a seamless UI experience.

@ProviderFor(MovieDisplay)
const movieDisplayProvider = MovieDisplayProvider._();

/// State provider for displaying movies in the UI.
/// - It decides between showing search results or top-rated movies.
/// - It listens to [movieSearchProvider] for changes in search state.
/// - It updates its state accordingly to provide a seamless UI experience.
final class MovieDisplayProvider
    extends $AsyncNotifierProvider<MovieDisplay, List<Movie>> {
  /// State provider for displaying movies in the UI.
  /// - It decides between showing search results or top-rated movies.
  /// - It listens to [movieSearchProvider] for changes in search state.
  /// - It updates its state accordingly to provide a seamless UI experience.
  const MovieDisplayProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'movieDisplayProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$movieDisplayHash();

  @$internal
  @override
  MovieDisplay create() => MovieDisplay();
}

String _$movieDisplayHash() => r'601b1a09c38d85aadcd6cbce73c968d70066ccc1';

/// State provider for displaying movies in the UI.
/// - It decides between showing search results or top-rated movies.
/// - It listens to [movieSearchProvider] for changes in search state.
/// - It updates its state accordingly to provide a seamless UI experience.

abstract class _$MovieDisplay extends $AsyncNotifier<List<Movie>> {
  FutureOr<List<Movie>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<List<Movie>>, List<Movie>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Movie>>, List<Movie>>,
              AsyncValue<List<Movie>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
