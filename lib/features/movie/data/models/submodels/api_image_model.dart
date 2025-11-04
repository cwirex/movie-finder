import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_image_model.freezed.dart';
part 'api_image_model.g.dart';

@freezed
abstract class ApiImageModel with _$ApiImageModel {
  const factory ApiImageModel({required String url}) = _ApiImageModel;

  factory ApiImageModel.fromJson(Map<String, dynamic> json) =>
      _$ApiImageModelFromJson(json);
}
