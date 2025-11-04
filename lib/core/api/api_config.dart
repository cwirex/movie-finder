/// Configuration class for API settings and parameters
abstract class ApiConfig {
  /// Base URL for the movie database API
  static const String baseUrl = 'https://api.imdbapi.dev';

  // Default parameters for movie search
  static const String defaultMovieType = 'MOVIE';
  static const int defaultMinVoteCount = 10000;
  static const double defaultMinRating = 8.0;
  static const int defaultSearchLimit = 20;

  // Default timeout durations for API requests
  static const Duration connectTimeout = Duration(seconds: 10);
  static const Duration receiveTimeout = Duration(seconds: 10);
}
