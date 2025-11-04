// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_title_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ApiTitleListResponse _$ApiTitleListResponseFromJson(
  Map<String, dynamic> json,
) => _ApiTitleListResponse(
  titles:
      (json['titles'] as List<dynamic>?)
          ?.map((e) => ApiTitleModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  totalCount: (json['totalCount'] as num?)?.toInt(),
  nextPageToken: json['nextPageToken'] as String?,
);

Map<String, dynamic> _$ApiTitleListResponseToJson(
  _ApiTitleListResponse instance,
) => <String, dynamic>{
  'titles': instance.titles.map((e) => e.toJson()).toList(),
  'totalCount': instance.totalCount,
  'nextPageToken': instance.nextPageToken,
};
