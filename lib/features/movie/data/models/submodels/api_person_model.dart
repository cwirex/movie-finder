import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_person_model.freezed.dart';
part 'api_person_model.g.dart';

/// Submodel for a person (e.g., director, star) from the API
@freezed
abstract class ApiPersonModel with _$ApiPersonModel {
  const factory ApiPersonModel({
    required String id,
    required String displayName,
  }) = _ApiPersonModel;

  factory ApiPersonModel.fromJson(Map<String, dynamic> json) =>
      _$ApiPersonModelFromJson(json);
}
