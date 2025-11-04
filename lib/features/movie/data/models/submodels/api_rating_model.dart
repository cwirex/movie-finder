import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_rating_model.freezed.dart';
part 'api_rating_model.g.dart';

/// Submodel for a rating from the API
@freezed
abstract class ApiRatingModel with _$ApiRatingModel {
  const factory ApiRatingModel({double? aggregateRating, int? voteCount}) =
      _ApiRatingModel;

  factory ApiRatingModel.fromJson(Map<String, dynamic> json) =>
      _$ApiRatingModelFromJson(json);
}
