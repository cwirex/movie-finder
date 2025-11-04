// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'api_title_list_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ApiTitleListResponse {

 List<ApiTitleModel> get titles;// Default empty list handles null/omitted API responses
 int? get totalCount; String? get nextPageToken;
/// Create a copy of ApiTitleListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiTitleListResponseCopyWith<ApiTitleListResponse> get copyWith => _$ApiTitleListResponseCopyWithImpl<ApiTitleListResponse>(this as ApiTitleListResponse, _$identity);

  /// Serializes this ApiTitleListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiTitleListResponse&&const DeepCollectionEquality().equals(other.titles, titles)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.nextPageToken, nextPageToken) || other.nextPageToken == nextPageToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(titles),totalCount,nextPageToken);

@override
String toString() {
  return 'ApiTitleListResponse(titles: $titles, totalCount: $totalCount, nextPageToken: $nextPageToken)';
}


}

/// @nodoc
abstract mixin class $ApiTitleListResponseCopyWith<$Res>  {
  factory $ApiTitleListResponseCopyWith(ApiTitleListResponse value, $Res Function(ApiTitleListResponse) _then) = _$ApiTitleListResponseCopyWithImpl;
@useResult
$Res call({
 List<ApiTitleModel> titles, int? totalCount, String? nextPageToken
});




}
/// @nodoc
class _$ApiTitleListResponseCopyWithImpl<$Res>
    implements $ApiTitleListResponseCopyWith<$Res> {
  _$ApiTitleListResponseCopyWithImpl(this._self, this._then);

  final ApiTitleListResponse _self;
  final $Res Function(ApiTitleListResponse) _then;

/// Create a copy of ApiTitleListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? titles = null,Object? totalCount = freezed,Object? nextPageToken = freezed,}) {
  return _then(_self.copyWith(
titles: null == titles ? _self.titles : titles // ignore: cast_nullable_to_non_nullable
as List<ApiTitleModel>,totalCount: freezed == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int?,nextPageToken: freezed == nextPageToken ? _self.nextPageToken : nextPageToken // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ApiTitleListResponse].
extension ApiTitleListResponsePatterns on ApiTitleListResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiTitleListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiTitleListResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiTitleListResponse value)  $default,){
final _that = this;
switch (_that) {
case _ApiTitleListResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiTitleListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ApiTitleListResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ApiTitleModel> titles,  int? totalCount,  String? nextPageToken)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiTitleListResponse() when $default != null:
return $default(_that.titles,_that.totalCount,_that.nextPageToken);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ApiTitleModel> titles,  int? totalCount,  String? nextPageToken)  $default,) {final _that = this;
switch (_that) {
case _ApiTitleListResponse():
return $default(_that.titles,_that.totalCount,_that.nextPageToken);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ApiTitleModel> titles,  int? totalCount,  String? nextPageToken)?  $default,) {final _that = this;
switch (_that) {
case _ApiTitleListResponse() when $default != null:
return $default(_that.titles,_that.totalCount,_that.nextPageToken);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApiTitleListResponse implements ApiTitleListResponse {
  const _ApiTitleListResponse({final  List<ApiTitleModel> titles = const [], this.totalCount, this.nextPageToken}): _titles = titles;
  factory _ApiTitleListResponse.fromJson(Map<String, dynamic> json) => _$ApiTitleListResponseFromJson(json);

 final  List<ApiTitleModel> _titles;
@override@JsonKey() List<ApiTitleModel> get titles {
  if (_titles is EqualUnmodifiableListView) return _titles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_titles);
}

// Default empty list handles null/omitted API responses
@override final  int? totalCount;
@override final  String? nextPageToken;

/// Create a copy of ApiTitleListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiTitleListResponseCopyWith<_ApiTitleListResponse> get copyWith => __$ApiTitleListResponseCopyWithImpl<_ApiTitleListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApiTitleListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiTitleListResponse&&const DeepCollectionEquality().equals(other._titles, _titles)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.nextPageToken, nextPageToken) || other.nextPageToken == nextPageToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_titles),totalCount,nextPageToken);

@override
String toString() {
  return 'ApiTitleListResponse(titles: $titles, totalCount: $totalCount, nextPageToken: $nextPageToken)';
}


}

/// @nodoc
abstract mixin class _$ApiTitleListResponseCopyWith<$Res> implements $ApiTitleListResponseCopyWith<$Res> {
  factory _$ApiTitleListResponseCopyWith(_ApiTitleListResponse value, $Res Function(_ApiTitleListResponse) _then) = __$ApiTitleListResponseCopyWithImpl;
@override @useResult
$Res call({
 List<ApiTitleModel> titles, int? totalCount, String? nextPageToken
});




}
/// @nodoc
class __$ApiTitleListResponseCopyWithImpl<$Res>
    implements _$ApiTitleListResponseCopyWith<$Res> {
  __$ApiTitleListResponseCopyWithImpl(this._self, this._then);

  final _ApiTitleListResponse _self;
  final $Res Function(_ApiTitleListResponse) _then;

/// Create a copy of ApiTitleListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? titles = null,Object? totalCount = freezed,Object? nextPageToken = freezed,}) {
  return _then(_ApiTitleListResponse(
titles: null == titles ? _self._titles : titles // ignore: cast_nullable_to_non_nullable
as List<ApiTitleModel>,totalCount: freezed == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int?,nextPageToken: freezed == nextPageToken ? _self.nextPageToken : nextPageToken // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
