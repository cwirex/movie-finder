// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'api_title_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ApiTitleModel {

 String get id; String get primaryTitle; int? get startYear; String? get plot; ApiImageModel? get primaryImage; ApiRatingModel? get rating; List<String> get genres; List<ApiPersonModel> get directors; List<ApiPersonModel> get stars;
/// Create a copy of ApiTitleModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiTitleModelCopyWith<ApiTitleModel> get copyWith => _$ApiTitleModelCopyWithImpl<ApiTitleModel>(this as ApiTitleModel, _$identity);

  /// Serializes this ApiTitleModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiTitleModel&&(identical(other.id, id) || other.id == id)&&(identical(other.primaryTitle, primaryTitle) || other.primaryTitle == primaryTitle)&&(identical(other.startYear, startYear) || other.startYear == startYear)&&(identical(other.plot, plot) || other.plot == plot)&&(identical(other.primaryImage, primaryImage) || other.primaryImage == primaryImage)&&(identical(other.rating, rating) || other.rating == rating)&&const DeepCollectionEquality().equals(other.genres, genres)&&const DeepCollectionEquality().equals(other.directors, directors)&&const DeepCollectionEquality().equals(other.stars, stars));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,primaryTitle,startYear,plot,primaryImage,rating,const DeepCollectionEquality().hash(genres),const DeepCollectionEquality().hash(directors),const DeepCollectionEquality().hash(stars));

@override
String toString() {
  return 'ApiTitleModel(id: $id, primaryTitle: $primaryTitle, startYear: $startYear, plot: $plot, primaryImage: $primaryImage, rating: $rating, genres: $genres, directors: $directors, stars: $stars)';
}


}

/// @nodoc
abstract mixin class $ApiTitleModelCopyWith<$Res>  {
  factory $ApiTitleModelCopyWith(ApiTitleModel value, $Res Function(ApiTitleModel) _then) = _$ApiTitleModelCopyWithImpl;
@useResult
$Res call({
 String id, String primaryTitle, int? startYear, String? plot, ApiImageModel? primaryImage, ApiRatingModel? rating, List<String> genres, List<ApiPersonModel> directors, List<ApiPersonModel> stars
});


$ApiImageModelCopyWith<$Res>? get primaryImage;$ApiRatingModelCopyWith<$Res>? get rating;

}
/// @nodoc
class _$ApiTitleModelCopyWithImpl<$Res>
    implements $ApiTitleModelCopyWith<$Res> {
  _$ApiTitleModelCopyWithImpl(this._self, this._then);

  final ApiTitleModel _self;
  final $Res Function(ApiTitleModel) _then;

/// Create a copy of ApiTitleModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? primaryTitle = null,Object? startYear = freezed,Object? plot = freezed,Object? primaryImage = freezed,Object? rating = freezed,Object? genres = null,Object? directors = null,Object? stars = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,primaryTitle: null == primaryTitle ? _self.primaryTitle : primaryTitle // ignore: cast_nullable_to_non_nullable
as String,startYear: freezed == startYear ? _self.startYear : startYear // ignore: cast_nullable_to_non_nullable
as int?,plot: freezed == plot ? _self.plot : plot // ignore: cast_nullable_to_non_nullable
as String?,primaryImage: freezed == primaryImage ? _self.primaryImage : primaryImage // ignore: cast_nullable_to_non_nullable
as ApiImageModel?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as ApiRatingModel?,genres: null == genres ? _self.genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,directors: null == directors ? _self.directors : directors // ignore: cast_nullable_to_non_nullable
as List<ApiPersonModel>,stars: null == stars ? _self.stars : stars // ignore: cast_nullable_to_non_nullable
as List<ApiPersonModel>,
  ));
}
/// Create a copy of ApiTitleModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApiImageModelCopyWith<$Res>? get primaryImage {
    if (_self.primaryImage == null) {
    return null;
  }

  return $ApiImageModelCopyWith<$Res>(_self.primaryImage!, (value) {
    return _then(_self.copyWith(primaryImage: value));
  });
}/// Create a copy of ApiTitleModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApiRatingModelCopyWith<$Res>? get rating {
    if (_self.rating == null) {
    return null;
  }

  return $ApiRatingModelCopyWith<$Res>(_self.rating!, (value) {
    return _then(_self.copyWith(rating: value));
  });
}
}


/// Adds pattern-matching-related methods to [ApiTitleModel].
extension ApiTitleModelPatterns on ApiTitleModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiTitleModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiTitleModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiTitleModel value)  $default,){
final _that = this;
switch (_that) {
case _ApiTitleModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiTitleModel value)?  $default,){
final _that = this;
switch (_that) {
case _ApiTitleModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String primaryTitle,  int? startYear,  String? plot,  ApiImageModel? primaryImage,  ApiRatingModel? rating,  List<String> genres,  List<ApiPersonModel> directors,  List<ApiPersonModel> stars)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiTitleModel() when $default != null:
return $default(_that.id,_that.primaryTitle,_that.startYear,_that.plot,_that.primaryImage,_that.rating,_that.genres,_that.directors,_that.stars);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String primaryTitle,  int? startYear,  String? plot,  ApiImageModel? primaryImage,  ApiRatingModel? rating,  List<String> genres,  List<ApiPersonModel> directors,  List<ApiPersonModel> stars)  $default,) {final _that = this;
switch (_that) {
case _ApiTitleModel():
return $default(_that.id,_that.primaryTitle,_that.startYear,_that.plot,_that.primaryImage,_that.rating,_that.genres,_that.directors,_that.stars);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String primaryTitle,  int? startYear,  String? plot,  ApiImageModel? primaryImage,  ApiRatingModel? rating,  List<String> genres,  List<ApiPersonModel> directors,  List<ApiPersonModel> stars)?  $default,) {final _that = this;
switch (_that) {
case _ApiTitleModel() when $default != null:
return $default(_that.id,_that.primaryTitle,_that.startYear,_that.plot,_that.primaryImage,_that.rating,_that.genres,_that.directors,_that.stars);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApiTitleModel implements ApiTitleModel {
  const _ApiTitleModel({required this.id, required this.primaryTitle, this.startYear, this.plot, this.primaryImage, this.rating, final  List<String> genres = const [], final  List<ApiPersonModel> directors = const [], final  List<ApiPersonModel> stars = const []}): _genres = genres,_directors = directors,_stars = stars;
  factory _ApiTitleModel.fromJson(Map<String, dynamic> json) => _$ApiTitleModelFromJson(json);

@override final  String id;
@override final  String primaryTitle;
@override final  int? startYear;
@override final  String? plot;
@override final  ApiImageModel? primaryImage;
@override final  ApiRatingModel? rating;
 final  List<String> _genres;
@override@JsonKey() List<String> get genres {
  if (_genres is EqualUnmodifiableListView) return _genres;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_genres);
}

 final  List<ApiPersonModel> _directors;
@override@JsonKey() List<ApiPersonModel> get directors {
  if (_directors is EqualUnmodifiableListView) return _directors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_directors);
}

 final  List<ApiPersonModel> _stars;
@override@JsonKey() List<ApiPersonModel> get stars {
  if (_stars is EqualUnmodifiableListView) return _stars;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stars);
}


/// Create a copy of ApiTitleModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiTitleModelCopyWith<_ApiTitleModel> get copyWith => __$ApiTitleModelCopyWithImpl<_ApiTitleModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApiTitleModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiTitleModel&&(identical(other.id, id) || other.id == id)&&(identical(other.primaryTitle, primaryTitle) || other.primaryTitle == primaryTitle)&&(identical(other.startYear, startYear) || other.startYear == startYear)&&(identical(other.plot, plot) || other.plot == plot)&&(identical(other.primaryImage, primaryImage) || other.primaryImage == primaryImage)&&(identical(other.rating, rating) || other.rating == rating)&&const DeepCollectionEquality().equals(other._genres, _genres)&&const DeepCollectionEquality().equals(other._directors, _directors)&&const DeepCollectionEquality().equals(other._stars, _stars));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,primaryTitle,startYear,plot,primaryImage,rating,const DeepCollectionEquality().hash(_genres),const DeepCollectionEquality().hash(_directors),const DeepCollectionEquality().hash(_stars));

@override
String toString() {
  return 'ApiTitleModel(id: $id, primaryTitle: $primaryTitle, startYear: $startYear, plot: $plot, primaryImage: $primaryImage, rating: $rating, genres: $genres, directors: $directors, stars: $stars)';
}


}

/// @nodoc
abstract mixin class _$ApiTitleModelCopyWith<$Res> implements $ApiTitleModelCopyWith<$Res> {
  factory _$ApiTitleModelCopyWith(_ApiTitleModel value, $Res Function(_ApiTitleModel) _then) = __$ApiTitleModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String primaryTitle, int? startYear, String? plot, ApiImageModel? primaryImage, ApiRatingModel? rating, List<String> genres, List<ApiPersonModel> directors, List<ApiPersonModel> stars
});


@override $ApiImageModelCopyWith<$Res>? get primaryImage;@override $ApiRatingModelCopyWith<$Res>? get rating;

}
/// @nodoc
class __$ApiTitleModelCopyWithImpl<$Res>
    implements _$ApiTitleModelCopyWith<$Res> {
  __$ApiTitleModelCopyWithImpl(this._self, this._then);

  final _ApiTitleModel _self;
  final $Res Function(_ApiTitleModel) _then;

/// Create a copy of ApiTitleModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? primaryTitle = null,Object? startYear = freezed,Object? plot = freezed,Object? primaryImage = freezed,Object? rating = freezed,Object? genres = null,Object? directors = null,Object? stars = null,}) {
  return _then(_ApiTitleModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,primaryTitle: null == primaryTitle ? _self.primaryTitle : primaryTitle // ignore: cast_nullable_to_non_nullable
as String,startYear: freezed == startYear ? _self.startYear : startYear // ignore: cast_nullable_to_non_nullable
as int?,plot: freezed == plot ? _self.plot : plot // ignore: cast_nullable_to_non_nullable
as String?,primaryImage: freezed == primaryImage ? _self.primaryImage : primaryImage // ignore: cast_nullable_to_non_nullable
as ApiImageModel?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as ApiRatingModel?,genres: null == genres ? _self._genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,directors: null == directors ? _self._directors : directors // ignore: cast_nullable_to_non_nullable
as List<ApiPersonModel>,stars: null == stars ? _self._stars : stars // ignore: cast_nullable_to_non_nullable
as List<ApiPersonModel>,
  ));
}

/// Create a copy of ApiTitleModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApiImageModelCopyWith<$Res>? get primaryImage {
    if (_self.primaryImage == null) {
    return null;
  }

  return $ApiImageModelCopyWith<$Res>(_self.primaryImage!, (value) {
    return _then(_self.copyWith(primaryImage: value));
  });
}/// Create a copy of ApiTitleModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApiRatingModelCopyWith<$Res>? get rating {
    if (_self.rating == null) {
    return null;
  }

  return $ApiRatingModelCopyWith<$Res>(_self.rating!, (value) {
    return _then(_self.copyWith(rating: value));
  });
}
}

// dart format on
