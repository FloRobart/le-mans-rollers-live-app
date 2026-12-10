// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ranking_filters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RankingFilters {

/// Text typed in the search field: a part of a team name or the beginning of a dossard.
 String get query;/// Category the teams must belong to, null to keep every category.
 String? get category;/// Country code the teams must come from, null to keep every country.
 String? get nationalityCode; bool get favoritesOnly; RankingSort get sort;
/// Create a copy of RankingFilters
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RankingFiltersCopyWith<RankingFilters> get copyWith => _$RankingFiltersCopyWithImpl<RankingFilters>(this as RankingFilters, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RankingFilters&&(identical(other.query, query) || other.query == query)&&(identical(other.category, category) || other.category == category)&&(identical(other.nationalityCode, nationalityCode) || other.nationalityCode == nationalityCode)&&(identical(other.favoritesOnly, favoritesOnly) || other.favoritesOnly == favoritesOnly)&&(identical(other.sort, sort) || other.sort == sort));
}


@override
int get hashCode => Object.hash(runtimeType,query,category,nationalityCode,favoritesOnly,sort);

@override
String toString() {
  return 'RankingFilters(query: $query, category: $category, nationalityCode: $nationalityCode, favoritesOnly: $favoritesOnly, sort: $sort)';
}


}

/// @nodoc
abstract mixin class $RankingFiltersCopyWith<$Res>  {
  factory $RankingFiltersCopyWith(RankingFilters value, $Res Function(RankingFilters) _then) = _$RankingFiltersCopyWithImpl;
@useResult
$Res call({
 String query, String? category, String? nationalityCode, bool favoritesOnly, RankingSort sort
});




}
/// @nodoc
class _$RankingFiltersCopyWithImpl<$Res>
    implements $RankingFiltersCopyWith<$Res> {
  _$RankingFiltersCopyWithImpl(this._self, this._then);

  final RankingFilters _self;
  final $Res Function(RankingFilters) _then;

/// Create a copy of RankingFilters
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,Object? category = freezed,Object? nationalityCode = freezed,Object? favoritesOnly = null,Object? sort = null,}) {
  return _then(_self.copyWith(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,nationalityCode: freezed == nationalityCode ? _self.nationalityCode : nationalityCode // ignore: cast_nullable_to_non_nullable
as String?,favoritesOnly: null == favoritesOnly ? _self.favoritesOnly : favoritesOnly // ignore: cast_nullable_to_non_nullable
as bool,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as RankingSort,
  ));
}

}


/// Adds pattern-matching-related methods to [RankingFilters].
extension RankingFiltersPatterns on RankingFilters {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RankingFilters value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RankingFilters() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RankingFilters value)  $default,){
final _that = this;
switch (_that) {
case _RankingFilters():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RankingFilters value)?  $default,){
final _that = this;
switch (_that) {
case _RankingFilters() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String query,  String? category,  String? nationalityCode,  bool favoritesOnly,  RankingSort sort)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RankingFilters() when $default != null:
return $default(_that.query,_that.category,_that.nationalityCode,_that.favoritesOnly,_that.sort);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String query,  String? category,  String? nationalityCode,  bool favoritesOnly,  RankingSort sort)  $default,) {final _that = this;
switch (_that) {
case _RankingFilters():
return $default(_that.query,_that.category,_that.nationalityCode,_that.favoritesOnly,_that.sort);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String query,  String? category,  String? nationalityCode,  bool favoritesOnly,  RankingSort sort)?  $default,) {final _that = this;
switch (_that) {
case _RankingFilters() when $default != null:
return $default(_that.query,_that.category,_that.nationalityCode,_that.favoritesOnly,_that.sort);case _:
  return null;

}
}

}

/// @nodoc


class _RankingFilters extends RankingFilters {
  const _RankingFilters({this.query = '', this.category, this.nationalityCode, this.favoritesOnly = false, this.sort = RankingSort.rank}): super._();
  

/// Text typed in the search field: a part of a team name or the beginning of a dossard.
@override@JsonKey() final  String query;
/// Category the teams must belong to, null to keep every category.
@override final  String? category;
/// Country code the teams must come from, null to keep every country.
@override final  String? nationalityCode;
@override@JsonKey() final  bool favoritesOnly;
@override@JsonKey() final  RankingSort sort;

/// Create a copy of RankingFilters
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RankingFiltersCopyWith<_RankingFilters> get copyWith => __$RankingFiltersCopyWithImpl<_RankingFilters>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RankingFilters&&(identical(other.query, query) || other.query == query)&&(identical(other.category, category) || other.category == category)&&(identical(other.nationalityCode, nationalityCode) || other.nationalityCode == nationalityCode)&&(identical(other.favoritesOnly, favoritesOnly) || other.favoritesOnly == favoritesOnly)&&(identical(other.sort, sort) || other.sort == sort));
}


@override
int get hashCode => Object.hash(runtimeType,query,category,nationalityCode,favoritesOnly,sort);

@override
String toString() {
  return 'RankingFilters(query: $query, category: $category, nationalityCode: $nationalityCode, favoritesOnly: $favoritesOnly, sort: $sort)';
}


}

/// @nodoc
abstract mixin class _$RankingFiltersCopyWith<$Res> implements $RankingFiltersCopyWith<$Res> {
  factory _$RankingFiltersCopyWith(_RankingFilters value, $Res Function(_RankingFilters) _then) = __$RankingFiltersCopyWithImpl;
@override @useResult
$Res call({
 String query, String? category, String? nationalityCode, bool favoritesOnly, RankingSort sort
});




}
/// @nodoc
class __$RankingFiltersCopyWithImpl<$Res>
    implements _$RankingFiltersCopyWith<$Res> {
  __$RankingFiltersCopyWithImpl(this._self, this._then);

  final _RankingFilters _self;
  final $Res Function(_RankingFilters) _then;

/// Create a copy of RankingFilters
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? category = freezed,Object? nationalityCode = freezed,Object? favoritesOnly = null,Object? sort = null,}) {
  return _then(_RankingFilters(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,nationalityCode: freezed == nationalityCode ? _self.nationalityCode : nationalityCode // ignore: cast_nullable_to_non_nullable
as String?,favoritesOnly: null == favoritesOnly ? _self.favoritesOnly : favoritesOnly // ignore: cast_nullable_to_non_nullable
as bool,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as RankingSort,
  ));
}


}

// dart format on
