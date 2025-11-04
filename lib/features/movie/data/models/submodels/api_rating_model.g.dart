// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_rating_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ApiRatingModel _$ApiRatingModelFromJson(Map<String, dynamic> json) =>
    _ApiRatingModel(
      aggregateRating: (json['aggregateRating'] as num?)?.toDouble(),
      voteCount: (json['voteCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ApiRatingModelToJson(_ApiRatingModel instance) =>
    <String, dynamic>{
      'aggregateRating': instance.aggregateRating,
      'voteCount': instance.voteCount,
    };
