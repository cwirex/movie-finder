import 'package:flutter_movie_finder/features/movie/data/repositories/movie_repository_impl.dart';
import 'package:flutter_movie_finder/features/movie/domain/repositories/movie_repository.dart';
import 'package:flutter_movie_finder/features/movie/presentation/providers/data_source_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'repository_providers.g.dart';

/// Provides the abstract [MovieRepository] for the application.
///
/// - This provider is responsible for instantiating the implementation
/// ([MovieRepositoryImpl]) and injecting its dependencies (the data source).
/// - The rest of the app will depend on this provider, not the concrete implementation.
@riverpod
MovieRepository movieRepository(Ref ref) {
  final dataSource = ref.watch(movieRemoteDataSourceProvider);

  return MovieRepositoryImpl(dataSource);
}
