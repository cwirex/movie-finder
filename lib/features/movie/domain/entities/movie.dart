/// Basic movie entity.
/// Used throughout the app for lists and brief info.
class Movie {
  final String id;
  final String title;
  final String? image;
  final int? year;
  final String? description;
  final double? rating;

  Movie({
    required this.id,
    required this.title,
    this.image,
    this.year,
    this.description,
    this.rating,
  });
}
