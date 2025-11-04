import 'package:flutter_movie_finder/features/movie/data/models/api_title_model.dart';
import 'package:flutter_movie_finder/features/movie/domain/entities/movie.dart';
import 'package:flutter_movie_finder/features/movie/domain/entities/movie_details.dart';

/// Mapper to convert API models to domain entities.
/// Handles mapping from ApiTitleModel to Movie and MovieDetails.
class ApiToEntityMapper {
  static Movie toMovie(ApiTitleModel apiModel) {
    return Movie(
      id: apiModel.id,
      title: apiModel.primaryTitle,
      image: apiModel.primaryImage?.url,
      year: apiModel.startYear,
      description: apiModel.plot,
      rating: apiModel.rating?.aggregateRating,
    );
  }

  static MovieDetails toMovieDetails(ApiTitleModel apiModel) {
    return MovieDetails(
      id: apiModel.id,
      title: apiModel.primaryTitle,
      image: apiModel.primaryImage?.url,
      year: apiModel.startYear,
      description: apiModel.plot,
      rating: apiModel.rating?.aggregateRating,
      genres: apiModel.genres,
      directors: apiModel.directors
          .map((person) => person.displayName)
          .toList(),
      stars: apiModel.stars.map((person) => person.displayName).toList(),
    );
  }

  static List<Movie> toMovieList(List<ApiTitleModel> apiModels) {
    return apiModels.map(toMovie).toList();
  }
}
