import 'package:flutter_movie_finder/features/movie/data/models/api_title_list_response.dart';
import 'package:flutter_movie_finder/features/movie/data/models/api_title_model.dart';
import 'package:flutter_movie_finder/features/movie/data/models/submodels/api_rating_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ApiRatingModel (simple submodel)', () {
    test('fromJson handles all fields', () {
      final json = {'aggregateRating': 8.2, 'voteCount': 130652};
      final model = ApiRatingModel.fromJson(json);

      expect(model.aggregateRating, 8.2);
      expect(model.voteCount, 130652);
    });

    test('fromJson handles null fields', () {
      final model = ApiRatingModel.fromJson({});

      expect(model.aggregateRating, isNull);
      expect(model.voteCount, isNull);
    });
  });

  group('ApiTitleModel', () {
    test('fromJson handles minimal data', () {
      final json = {
        'id': 'tt30144839',
        'primaryTitle': 'One Battle After Another',
      };
      final model = ApiTitleModel.fromJson(json);

      expect(model.id, 'tt30144839');
      expect(model.primaryTitle, 'One Battle After Another');
      expect(model.startYear, isNull);
      expect(model.plot, isNull);
      expect(model.primaryImage, isNull);
      expect(model.rating, isNull);
      expect(model.directors, isEmpty);
      expect(model.stars, isEmpty);
      expect(model.genres, isEmpty);
    });

    test('fromJson handles complete data', () {
      final json = {
        'id': 'tt30144839',
        'primaryTitle': 'One Battle After Another',
        'startYear': 2025,
        'plot': 'When their evil enemy resurfaces after 16 years...',
        'primaryImage': {'url': 'https://example.com/default.jpg'},
        'rating': {'aggregateRating': 8.2, 'voteCount': 130652},
        'genres': ['Action', 'Adventure'],
        'directors': [
          {'id': 'nm0000759', 'displayName': 'Paul Thomas Anderson'},
        ],
        'stars': [
          {'id': 'nm0000138', 'displayName': 'Leonardo DiCaprio'},
        ],
      };

      final model = ApiTitleModel.fromJson(json);

      expect(model.id, 'tt30144839');
      expect(model.primaryTitle, 'One Battle After Another');
      expect(model.startYear, 2025);
      expect(model.plot, 'When their evil enemy resurfaces after 16 years...');
      expect(model.primaryImage?.url, 'https://example.com/default.jpg');
      expect(model.rating?.aggregateRating, 8.2);
      expect(model.rating?.voteCount, 130652);
      expect(model.genres.length, 2);
      expect(model.genres, ['Action', 'Adventure']);
      expect(model.directors.length, 1);
      expect(model.directors.first.displayName, 'Paul Thomas Anderson');
      expect(model.stars.length, 1);
      expect(model.stars.first.displayName, 'Leonardo DiCaprio');
    });
  });

  group('ApiTitleListResponse', () {
    late Map<String, dynamic> json;

    setUp(() {
      json = {
        'titles': [
          {'id': 'tt30144839', 'primaryTitle': 'One Battle After Another'},
          {
            'id': 'tt30472557',
            'primaryTitle': 'Chainsaw Man - The Movie: Reze Arc',
          },
        ],
        'totalCount': 1766,
        'nextPageToken': 'eyJlc1Rva2VuIjpbIjQ1MCIsIjQ1MCIsInR0MDQ2OTQ5NCJd...',
      };
    });

    test('fromJson creates response correctly', () {
      final response = ApiTitleListResponse.fromJson(json);

      expect(response.titles.length, 2);
      expect(response.titles[0].id, 'tt30144839');
      expect(
        response.titles[1].primaryTitle,
        'Chainsaw Man - The Movie: Reze Arc',
      );
      expect(response.totalCount, 1766);
      expect(
        response.nextPageToken,
        'eyJlc1Rva2VuIjpbIjQ1MCIsIjQ1MCIsInR0MDQ2OTQ5NCJd...',
      );
    });

    test('handles round-trip serialization', () {
      final response = ApiTitleListResponse.fromJson(json);
      final roundTrip = ApiTitleListResponse.fromJson(response.toJson());

      expect(roundTrip.titles.length, response.titles.length);
      expect(roundTrip.totalCount, response.totalCount);
      expect(roundTrip.nextPageToken, response.nextPageToken);
    });
  });
}
