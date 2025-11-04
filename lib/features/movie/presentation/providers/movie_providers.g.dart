// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// State provider for displaying movies in the UI.
/// - It decides between showing search results or top-rated movies.

@ProviderFor(movieDisplay)
const movieDisplayProvider = MovieDisplayProvider._();

/// State provider for displaying movies in the UI.
/// - It decides between showing search results or top-rated movies.

final class MovieDisplayProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Movie>>,
          List<Movie>,
          FutureOr<List<Movie>>
        >
    with $FutureModifier<List<Movie>>, $FutureProvider<List<Movie>> {
  /// State provider for displaying movies in the UI.
  /// - It decides between showing search results or top-rated movies.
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
  $FutureProviderElement<List<Movie>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Movie>> create(Ref ref) {
    return movieDisplay(ref);
  }
}

String _$movieDisplayHash() => r'b2c42ed51f6d66510ce9a32e4ed2fbefcc9b19ca';

/// State provider for the list of top-rated movies.
/// - It automatically fetches the data on first read.
/// - Keep alive to cache the data.

@ProviderFor(topRatedMovies)
const topRatedMoviesProvider = TopRatedMoviesProvider._();

/// State provider for the list of top-rated movies.
/// - It automatically fetches the data on first read.
/// - Keep alive to cache the data.

final class TopRatedMoviesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Movie>>,
          List<Movie>,
          FutureOr<List<Movie>>
        >
    with $FutureModifier<List<Movie>>, $FutureProvider<List<Movie>> {
  /// State provider for the list of top-rated movies.
  /// - It automatically fetches the data on first read.
  /// - Keep alive to cache the data.
  const TopRatedMoviesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'topRatedMoviesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$topRatedMoviesHash();

  @$internal
  @override
  $FutureProviderElement<List<Movie>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Movie>> create(Ref ref) {
    return topRatedMovies(ref);
  }
}

String _$topRatedMoviesHash() => r'077bba39139a6b61d472d27ec8b168d03262c71a';

/// State provider for a single movie's details.
/// - It uses `.family` to accept a movieId as a parameter.

@ProviderFor(MovieDetailsData)
const movieDetailsDataProvider = MovieDetailsDataFamily._();

/// State provider for a single movie's details.
/// - It uses `.family` to accept a movieId as a parameter.
final class MovieDetailsDataProvider
    extends $AsyncNotifierProvider<MovieDetailsData, MovieDetails> {
  /// State provider for a single movie's details.
  /// - It uses `.family` to accept a movieId as a parameter.
  const MovieDetailsDataProvider._({
    required MovieDetailsDataFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'movieDetailsDataProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$movieDetailsDataHash();

  @override
  String toString() {
    return r'movieDetailsDataProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  MovieDetailsData create() => MovieDetailsData();

  @override
  bool operator ==(Object other) {
    return other is MovieDetailsDataProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$movieDetailsDataHash() => r'b38ca150bf275b7776cb7f253292c4728e6cd1fe';

/// State provider for a single movie's details.
/// - It uses `.family` to accept a movieId as a parameter.

final class MovieDetailsDataFamily extends $Family
    with
        $ClassFamilyOverride<
          MovieDetailsData,
          AsyncValue<MovieDetails>,
          MovieDetails,
          FutureOr<MovieDetails>,
          String
        > {
  const MovieDetailsDataFamily._()
    : super(
        retry: null,
        name: r'movieDetailsDataProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// State provider for a single movie's details.
  /// - It uses `.family` to accept a movieId as a parameter.

  MovieDetailsDataProvider call(String movieId) =>
      MovieDetailsDataProvider._(argument: movieId, from: this);

  @override
  String toString() => r'movieDetailsDataProvider';
}

/// State provider for a single movie's details.
/// - It uses `.family` to accept a movieId as a parameter.

abstract class _$MovieDetailsData extends $AsyncNotifier<MovieDetails> {
  late final _$args = ref.$arg as String;
  String get movieId => _$args;

  FutureOr<MovieDetails> build(String movieId);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref = this.ref as $Ref<AsyncValue<MovieDetails>, MovieDetails>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<MovieDetails>, MovieDetails>,
              AsyncValue<MovieDetails>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

/// State provider for movie search results.
/// This notifier does not fetch anything on build.
/// It's state is [AsyncValue<List<Movie>?>]
/// - `data(null)`: No search is active.
/// - `data([])`: Search was active and returned 0 results.
/// - `data([...])`: Search was active and returned results.

@ProviderFor(MovieSearch)
const movieSearchProvider = MovieSearchProvider._();

/// State provider for movie search results.
/// This notifier does not fetch anything on build.
/// It's state is [AsyncValue<List<Movie>?>]
/// - `data(null)`: No search is active.
/// - `data([])`: Search was active and returned 0 results.
/// - `data([...])`: Search was active and returned results.
final class MovieSearchProvider
    extends $AsyncNotifierProvider<MovieSearch, List<Movie>?> {
  /// State provider for movie search results.
  /// This notifier does not fetch anything on build.
  /// It's state is [AsyncValue<List<Movie>?>]
  /// - `data(null)`: No search is active.
  /// - `data([])`: Search was active and returned 0 results.
  /// - `data([...])`: Search was active and returned results.
  const MovieSearchProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'movieSearchProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$movieSearchHash();

  @$internal
  @override
  MovieSearch create() => MovieSearch();
}

String _$movieSearchHash() => r'a5e2ddfab132170fd5151208500528fd1dde97a3';

/// State provider for movie search results.
/// This notifier does not fetch anything on build.
/// It's state is [AsyncValue<List<Movie>?>]
/// - `data(null)`: No search is active.
/// - `data([])`: Search was active and returned 0 results.
/// - `data([...])`: Search was active and returned results.

abstract class _$MovieSearch extends $AsyncNotifier<List<Movie>?> {
  FutureOr<List<Movie>?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<List<Movie>?>, List<Movie>?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Movie>?>, List<Movie>?>,
              AsyncValue<List<Movie>?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
