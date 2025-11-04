import 'package:flutter_movie_finder/features/movie/data/models/api_title_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_title_list_response.freezed.dart';
part 'api_title_list_response.g.dart';

/// Model for responses returning a list of titles
@freezed
abstract class ApiTitleListResponse with _$ApiTitleListResponse {
  // This model perfectly fits both /search/titles AND /titles
  const factory ApiTitleListResponse({
    @Default([])
    List<ApiTitleModel>
    titles, // Default empty list handles null/omitted API responses
    int? totalCount,
    String? nextPageToken,
  }) = _ApiTitleListResponse;

  factory ApiTitleListResponse.fromJson(Map<String, dynamic> json) =>
      _$ApiTitleListResponseFromJson(json);
}
