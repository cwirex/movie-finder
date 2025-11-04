import 'package:dio/dio.dart';
import 'package:flutter_movie_finder/core/api/api_config.dart';
import 'package:flutter_movie_finder/features/movie/data/data_sources/movie_remote_data_source.dart';
import 'package:flutter_movie_finder/features/movie/data/data_sources/movie_remote_data_source_impl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'data_source_providers.g.dart';

/// Provides an instance of [Dio] configured for the movie API
@Riverpod(keepAlive: true)
Dio movieDio(Ref ref) {
  final options = BaseOptions(
    baseUrl: ApiConfig.baseUrl,
    connectTimeout: ApiConfig.connectTimeout,
    receiveTimeout: ApiConfig.receiveTimeout,
  );
  return Dio(options);
}

/// Provides an instance of [MovieRemoteDataSourceImpl]
/// This provider depends on [movieDioProvider] to get the Dio client.
@riverpod
MovieRemoteDataSource movieRemoteDataSource(Ref ref) {
  final dio = ref.watch(movieDioProvider);

  return MovieRemoteDataSourceImpl(dio);
}
