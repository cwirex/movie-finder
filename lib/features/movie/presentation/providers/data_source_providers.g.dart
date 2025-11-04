// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data_source_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides an instance of [Dio] configured for the movie API

@ProviderFor(movieDio)
const movieDioProvider = MovieDioProvider._();

/// Provides an instance of [Dio] configured for the movie API

final class MovieDioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// Provides an instance of [Dio] configured for the movie API
  const MovieDioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'movieDioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$movieDioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return movieDio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$movieDioHash() => r'f2d67c7fe02ef34c8afeabf6fd796586366144b9';

/// Provides an instance of [MovieRemoteDataSourceImpl]
/// This provider depends on [movieDioProvider] to get the Dio client.

@ProviderFor(movieRemoteDataSource)
const movieRemoteDataSourceProvider = MovieRemoteDataSourceProvider._();

/// Provides an instance of [MovieRemoteDataSourceImpl]
/// This provider depends on [movieDioProvider] to get the Dio client.

final class MovieRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          MovieRemoteDataSource,
          MovieRemoteDataSource,
          MovieRemoteDataSource
        >
    with $Provider<MovieRemoteDataSource> {
  /// Provides an instance of [MovieRemoteDataSourceImpl]
  /// This provider depends on [movieDioProvider] to get the Dio client.
  const MovieRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'movieRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$movieRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<MovieRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MovieRemoteDataSource create(Ref ref) {
    return movieRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MovieRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MovieRemoteDataSource>(value),
    );
  }
}

String _$movieRemoteDataSourceHash() =>
    r'61bada17d42622fc35d15e87507243a656479765';
