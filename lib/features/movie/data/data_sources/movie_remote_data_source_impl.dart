import 'package:dio/dio.dart';
import 'package:flutter_movie_finder/core/api/api_config.dart';
import 'package:flutter_movie_finder/features/movie/data/models/api_title_list_response.dart';
import 'package:flutter_movie_finder/features/movie/data/models/api_title_model.dart';

import 'movie_remote_data_source.dart';

/// Implementation of [MovieRemoteDataSource] using Dio for HTTP requests
/// - Handles fetching top-rated movies, searching movies, and getting movie details.
/// - Uses ApiConfig for default parameters.
class MovieRemoteDataSourceImpl implements MovieRemoteDataSource {
  MovieRemoteDataSourceImpl(this._dio);
  final Dio _dio;

  @override
  Future<ApiTitleListResponse> getTopRatedMovies() async {
    final response = await _dio.get(
      '/titles',
      queryParameters: {
        'types': ApiConfig.defaultMovieType,
        'minVoteCount': ApiConfig.defaultMinVoteCount,
        'minAggregateRating': ApiConfig.defaultMinRating,
      },
    );
    return ApiTitleListResponse.fromJson(response.data);
  }

  @override
  Future<ApiTitleListResponse> searchMovies(String query) async {
    final response = await _dio.get(
      '/search/titles',
      queryParameters: {'query': query, 'limit': ApiConfig.defaultSearchLimit},
    );
    return ApiTitleListResponse.fromJson(response.data);
  }

  @override
  Future<ApiTitleModel> getMovieDetails(String id) async {
    final response = await _dio.get('/titles/$id');
    return ApiTitleModel.fromJson(response.data);
  }
}
