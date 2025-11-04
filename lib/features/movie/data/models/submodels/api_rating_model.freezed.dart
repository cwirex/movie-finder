// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'api_rating_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ApiRatingModel {

 double? get aggregateRating; int? get voteCount;
/// Create a copy of ApiRatingModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiRatingModelCopyWith<ApiRatingModel> get copyWith => _$ApiRatingModelCopyWithImpl<ApiRatingModel>(this as ApiRatingModel, _$identity);

  /// Serializes this ApiRatingModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiRatingModel&&(identical(other.aggregateRating, aggregateRating) || other.aggregateRating == aggregateRating)&&(identical(other.voteCount, voteCount) || other.voteCount == voteCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,aggregateRating,voteCount);

@override
String toString() {
  return 'ApiRatingModel(aggregateRating: $aggregateRating, voteCount: $voteCount)';
}


}

/// @nodoc
abstract mixin class $ApiRatingModelCopyWith<$Res>  {
  factory $ApiRatingModelCopyWith(ApiRatingModel value, $Res Function(ApiRatingModel) _then) = _$ApiRatingModelCopyWithImpl;
@useResult
$Res call({
 double? aggregateRating, int? voteCount
});




}
/// @nodoc
class _$ApiRatingModelCopyWithImpl<$Res>
    implements $ApiRatingModelCopyWith<$Res> {
  _$ApiRatingModelCopyWithImpl(this._self, this._then);

  final ApiRatingModel _self;
  final $Res Function(ApiRatingModel) _then;

/// Create a copy of ApiRatingModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? aggregateRating = freezed,Object? voteCount = freezed,}) {
  return _then(_self.copyWith(
aggregateRating: freezed == aggregateRating ? _self.aggregateRating : aggregateRating // ignore: cast_nullable_to_non_nullable
as double?,voteCount: freezed == voteCount ? _self.voteCount : voteCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ApiRatingModel].
extension ApiRatingModelPatterns on ApiRatingModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiRatingModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiRatingModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiRatingModel value)  $default,){
final _that = this;
switch (_that) {
case _ApiRatingModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiRatingModel value)?  $default,){
final _that = this;
switch (_that) {
case _ApiRatingModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double? aggregateRating,  int? voteCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiRatingModel() when $default != null:
return $default(_that.aggregateRating,_that.voteCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double? aggregateRating,  int? voteCount)  $default,) {final _that = this;
switch (_that) {
case _ApiRatingModel():
return $default(_that.aggregateRating,_that.voteCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double? aggregateRating,  int? voteCount)?  $default,) {final _that = this;
switch (_that) {
case _ApiRatingModel() when $default != null:
return $default(_that.aggregateRating,_that.voteCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApiRatingModel implements ApiRatingModel {
  const _ApiRatingModel({this.aggregateRating, this.voteCount});
  factory _ApiRatingModel.fromJson(Map<String, dynamic> json) => _$ApiRatingModelFromJson(json);

@override final  double? aggregateRating;
@override final  int? voteCount;

/// Create a copy of ApiRatingModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiRatingModelCopyWith<_ApiRatingModel> get copyWith => __$ApiRatingModelCopyWithImpl<_ApiRatingModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApiRatingModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiRatingModel&&(identical(other.aggregateRating, aggregateRating) || other.aggregateRating == aggregateRating)&&(identical(other.voteCount, voteCount) || other.voteCount == voteCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,aggregateRating,voteCount);

@override
String toString() {
  return 'ApiRatingModel(aggregateRating: $aggregateRating, voteCount: $voteCount)';
}


}

/// @nodoc
abstract mixin class _$ApiRatingModelCopyWith<$Res> implements $ApiRatingModelCopyWith<$Res> {
  factory _$ApiRatingModelCopyWith(_ApiRatingModel value, $Res Function(_ApiRatingModel) _then) = __$ApiRatingModelCopyWithImpl;
@override @useResult
$Res call({
 double? aggregateRating, int? voteCount
});




}
/// @nodoc
class __$ApiRatingModelCopyWithImpl<$Res>
    implements _$ApiRatingModelCopyWith<$Res> {
  __$ApiRatingModelCopyWithImpl(this._self, this._then);

  final _ApiRatingModel _self;
  final $Res Function(_ApiRatingModel) _then;

/// Create a copy of ApiRatingModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? aggregateRating = freezed,Object? voteCount = freezed,}) {
  return _then(_ApiRatingModel(
aggregateRating: freezed == aggregateRating ? _self.aggregateRating : aggregateRating // ignore: cast_nullable_to_non_nullable
as double?,voteCount: freezed == voteCount ? _self.voteCount : voteCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
