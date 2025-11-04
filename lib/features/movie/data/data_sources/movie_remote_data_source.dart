import 'package:flutter_movie_finder/features/movie/data/models/api_title_list_response.dart';
import 'package:flutter_movie_finder/features/movie/data/models/api_title_model.dart';

/// Remote data source interface for movie-related API calls
///
/// Defines methods to fetch top-rated movies, search movies, and get movie details.
abstract interface class MovieRemoteDataSource {
  Future<ApiTitleListResponse> getTopRatedMovies();
  Future<ApiTitleListResponse> searchMovies(String query);
  Future<ApiTitleModel> getMovieDetails(String id);
}
