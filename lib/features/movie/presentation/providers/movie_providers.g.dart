// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// State provider for the list of top-rated movies.
/// It automatically fetches the data on first read.

@ProviderFor(TopRatedMovies)
const topRatedMoviesProvider = TopRatedMoviesProvider._();

/// State provider for the list of top-rated movies.
/// It automatically fetches the data on first read.
final class TopRatedMoviesProvider
    extends $AsyncNotifierProvider<TopRatedMovies, List<Movie>> {
  /// State provider for the list of top-rated movies.
  /// It automatically fetches the data on first read.
  const TopRatedMoviesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'topRatedMoviesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$topRatedMoviesHash();

  @$internal
  @override
  TopRatedMovies create() => TopRatedMovies();
}

String _$topRatedMoviesHash() => r'4374e726fe06f01281f493bb97a3d198749a7af1';

/// State provider for the list of top-rated movies.
/// It automatically fetches the data on first read.

abstract class _$TopRatedMovies extends $AsyncNotifier<List<Movie>> {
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

/// State provider for a single movie's details.
/// It uses `.family` to accept a movieId as a parameter.

@ProviderFor(MovieDetailsData)
const movieDetailsDataProvider = MovieDetailsDataFamily._();

/// State provider for a single movie's details.
/// It uses `.family` to accept a movieId as a parameter.
final class MovieDetailsDataProvider
    extends $AsyncNotifierProvider<MovieDetailsData, MovieDetails> {
  /// State provider for a single movie's details.
  /// It uses `.family` to accept a movieId as a parameter.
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
/// It uses `.family` to accept a movieId as a parameter.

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
  /// It uses `.family` to accept a movieId as a parameter.

  MovieDetailsDataProvider call(String movieId) =>
      MovieDetailsDataProvider._(argument: movieId, from: this);

  @override
  String toString() => r'movieDetailsDataProvider';
}

/// State provider for a single movie's details.
/// It uses `.family` to accept a movieId as a parameter.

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

@ProviderFor(MovieSearch)
const movieSearchProvider = MovieSearchProvider._();

/// State provider for movie search results.
/// This notifier does not fetch anything on build.
final class MovieSearchProvider
    extends $AsyncNotifierProvider<MovieSearch, List<Movie>> {
  /// State provider for movie search results.
  /// This notifier does not fetch anything on build.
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

String _$movieSearchHash() => r'90417ae737e0ea0974229a41aa4cb40e0d0c41f5';

/// State provider for movie search results.
/// This notifier does not fetch anything on build.

abstract class _$MovieSearch extends $AsyncNotifier<List<Movie>> {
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
