import 'package:flutter_movie_finder/features/movie/data/models/submodels/api_image_model.dart';
import 'package:flutter_movie_finder/features/movie/data/models/submodels/api_person_model.dart';
import 'package:flutter_movie_finder/features/movie/data/models/submodels/api_rating_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_title_model.freezed.dart';
part 'api_title_model.g.dart';

/// Model for a movie title from the API
@freezed
abstract class ApiTitleModel with _$ApiTitleModel {
  const factory ApiTitleModel({
    required String id,
    required String primaryTitle,
    int? startYear,
    String? plot,
    ApiImageModel? primaryImage,
    ApiRatingModel? rating,
    @Default([]) List<String> genres,
    @Default([]) List<ApiPersonModel> directors,
    @Default([]) List<ApiPersonModel> stars,
    // ... other fields as needed
  }) = _ApiTitleModel;

  factory ApiTitleModel.fromJson(Map<String, dynamic> json) =>
      _$ApiTitleModelFromJson(json);
}
