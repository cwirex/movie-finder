// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_title_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ApiTitleModel _$ApiTitleModelFromJson(
  Map<String, dynamic> json,
) => _ApiTitleModel(
  id: json['id'] as String,
  primaryTitle: json['primaryTitle'] as String,
  startYear: (json['startYear'] as num?)?.toInt(),
  plot: json['plot'] as String?,
  primaryImage: json['primaryImage'] == null
      ? null
      : ApiImageModel.fromJson(json['primaryImage'] as Map<String, dynamic>),
  rating: json['rating'] == null
      ? null
      : ApiRatingModel.fromJson(json['rating'] as Map<String, dynamic>),
  genres:
      (json['genres'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  directors:
      (json['directors'] as List<dynamic>?)
          ?.map((e) => ApiPersonModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  stars:
      (json['stars'] as List<dynamic>?)
          ?.map((e) => ApiPersonModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$ApiTitleModelToJson(_ApiTitleModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'primaryTitle': instance.primaryTitle,
      'startYear': instance.startYear,
      'plot': instance.plot,
      'primaryImage': instance.primaryImage?.toJson(),
      'rating': instance.rating?.toJson(),
      'genres': instance.genres,
      'directors': instance.directors.map((e) => e.toJson()).toList(),
      'stars': instance.stars.map((e) => e.toJson()).toList(),
    };
