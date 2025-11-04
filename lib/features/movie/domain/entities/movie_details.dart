import 'package:flutter_movie_finder/features/movie/domain/entities/movie.dart';

/// Extended movie details entity.
/// Used for detailed movie info screens.
class MovieDetails extends Movie {
  final List<String> genres;
  final List<String> directors;
  final List<String> stars;

  MovieDetails({
    required super.id,
    required super.title,
    super.image,
    super.year,
    super.description,
    super.rating,
    this.genres = const [],
    this.directors = const [],
    this.stars = const [],
  });
}
