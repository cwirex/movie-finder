// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repository_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the abstract [MovieRepository] for the application.
///
/// - This provider is responsible for instantiating the implementation
/// ([MovieRepositoryImpl]) and injecting its dependencies (the data source).
/// - The rest of the app will depend on this provider, not the concrete implementation.

@ProviderFor(movieRepository)
const movieRepositoryProvider = MovieRepositoryProvider._();

/// Provides the abstract [MovieRepository] for the application.
///
/// - This provider is responsible for instantiating the implementation
/// ([MovieRepositoryImpl]) and injecting its dependencies (the data source).
/// - The rest of the app will depend on this provider, not the concrete implementation.

final class MovieRepositoryProvider
    extends
        $FunctionalProvider<MovieRepository, MovieRepository, MovieRepository>
    with $Provider<MovieRepository> {
  /// Provides the abstract [MovieRepository] for the application.
  ///
  /// - This provider is responsible for instantiating the implementation
  /// ([MovieRepositoryImpl]) and injecting its dependencies (the data source).
  /// - The rest of the app will depend on this provider, not the concrete implementation.
  const MovieRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'movieRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$movieRepositoryHash();

  @$internal
  @override
  $ProviderElement<MovieRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MovieRepository create(Ref ref) {
    return movieRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MovieRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MovieRepository>(value),
    );
  }
}

String _$movieRepositoryHash() => r'fc88d6d58129361f1342d1b165d579141c584b94';
