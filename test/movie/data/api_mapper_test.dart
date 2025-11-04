import 'package:flutter_movie_finder/features/movie/data/mappers/api_to_entity_mapper.dart';
import 'package:flutter_movie_finder/features/movie/data/models/api_title_model.dart';
import 'package:flutter_movie_finder/features/movie/data/models/submodels/api_image_model.dart';
import 'package:flutter_movie_finder/features/movie/data/models/submodels/api_person_model.dart';
import 'package:flutter_movie_finder/features/movie/data/models/submodels/api_rating_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ApiToEntityMapper', () {
    group('toMovie', () {
      test('maps minimal ApiTitleModel to Movie correctly', () {
        final apiModel = const ApiTitleModel(
          id: 'tt30144839',
          primaryTitle: 'One Battle After Another',
        );

        final movie = ApiToEntityMapper.toMovie(apiModel);

        expect(movie.id, 'tt30144839');
        expect(movie.title, 'One Battle After Another');
        expect(movie.image, isNull);
        expect(movie.year, isNull);
      });
    });

    group('toMovieDetails', () {
      test('maps ApiTitleModel to MovieDetails correctly', () {
        final apiModel = const ApiTitleModel(
          id: 'tt30144839',
          primaryTitle: 'One Battle After Another',
          startYear: 2025,
          plot: 'When their evil enemy resurfaces after 16 years...',
          primaryImage: ApiImageModel(url: 'https://example.com/default.jpg'),
          rating: ApiRatingModel(aggregateRating: 8.2, voteCount: 130652),
          genres: ['Action', 'Adventure'],
          directors: [
            ApiPersonModel(
              id: 'nm0000759',
              displayName: 'Paul Thomas Anderson',
            ),
          ],
          stars: [
            ApiPersonModel(id: 'nm0000138', displayName: 'Leonardo DiCaprio'),
          ],
        );

        final movieDetails = ApiToEntityMapper.toMovieDetails(apiModel);

        expect(movieDetails.id, 'tt30144839');
        expect(movieDetails.title, 'One Battle After Another');
        expect(movieDetails.year, 2025);
        expect(
          movieDetails.description,
          'When their evil enemy resurfaces after 16 years...',
        );
        expect(movieDetails.image, 'https://example.com/default.jpg');
        expect(movieDetails.rating, 8.2);
        expect(movieDetails.genres, ['Action', 'Adventure']);
        expect(movieDetails.directors, ['Paul Thomas Anderson']);
        expect(movieDetails.stars, ['Leonardo DiCaprio']);
      });
    });

    group('toMovieList', () {
      test('maps list of ApiTitleModel to list of Movie correctly', () {
        final apiModels = [
          const ApiTitleModel(
            id: 'tt30144839',
            primaryTitle: 'One Battle After Another',
          ),
          const ApiTitleModel(
            id: 'tt30472557',
            primaryTitle: 'Chainsaw Man - The Movie: Reze Arc',
          ),
        ];

        final movies = ApiToEntityMapper.toMovieList(apiModels);

        expect(movies.length, 2);
        expect(movies[0].id, 'tt30144839');
        expect(movies[0].title, 'One Battle After Another');
        expect(movies[1].id, 'tt30472557');
        expect(movies[1].title, 'Chainsaw Man - The Movie: Reze Arc');
      });
    });
  });
}
