// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'team_with_pagination.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TeamWithPagination {

 List<Team> get data; Pagination get pagination;
/// Create a copy of TeamWithPagination
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamWithPaginationCopyWith<TeamWithPagination> get copyWith => _$TeamWithPaginationCopyWithImpl<TeamWithPagination>(this as TeamWithPagination, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamWithPagination&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.pagination, pagination) || other.pagination == pagination));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),pagination);

@override
String toString() {
  return 'TeamWithPagination(data: $data, pagination: $pagination)';
}


}

/// @nodoc
abstract mixin class $TeamWithPaginationCopyWith<$Res>  {
  factory $TeamWithPaginationCopyWith(TeamWithPagination value, $Res Function(TeamWithPagination) _then) = _$TeamWithPaginationCopyWithImpl;
@useResult
$Res call({
 List<Team> data, Pagination pagination
});


$PaginationCopyWith<$Res> get pagination;

}
/// @nodoc
class _$TeamWithPaginationCopyWithImpl<$Res>
    implements $TeamWithPaginationCopyWith<$Res> {
  _$TeamWithPaginationCopyWithImpl(this._self, this._then);

  final TeamWithPagination _self;
  final $Res Function(TeamWithPagination) _then;

/// Create a copy of TeamWithPagination
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,Object? pagination = null,}) {
  return _then(_self.copyWith(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<Team>,pagination: null == pagination ? _self.pagination : pagination // ignore: cast_nullable_to_non_nullable
as Pagination,
  ));
}
/// Create a copy of TeamWithPagination
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaginationCopyWith<$Res> get pagination {
  
  return $PaginationCopyWith<$Res>(_self.pagination, (value) {
    return _then(_self.copyWith(pagination: value));
  });
}
}


/// Adds pattern-matching-related methods to [TeamWithPagination].
extension TeamWithPaginationPatterns on TeamWithPagination {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeamWithPagination value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeamWithPagination() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeamWithPagination value)  $default,){
final _that = this;
switch (_that) {
case _TeamWithPagination():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeamWithPagination value)?  $default,){
final _that = this;
switch (_that) {
case _TeamWithPagination() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Team> data,  Pagination pagination)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeamWithPagination() when $default != null:
return $default(_that.data,_that.pagination);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Team> data,  Pagination pagination)  $default,) {final _that = this;
switch (_that) {
case _TeamWithPagination():
return $default(_that.data,_that.pagination);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Team> data,  Pagination pagination)?  $default,) {final _that = this;
switch (_that) {
case _TeamWithPagination() when $default != null:
return $default(_that.data,_that.pagination);case _:
  return null;

}
}

}

/// @nodoc


class _TeamWithPagination implements TeamWithPagination {
  const _TeamWithPagination({required final  List<Team> data, required this.pagination}): _data = data;
  

 final  List<Team> _data;
@override List<Team> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override final  Pagination pagination;

/// Create a copy of TeamWithPagination
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeamWithPaginationCopyWith<_TeamWithPagination> get copyWith => __$TeamWithPaginationCopyWithImpl<_TeamWithPagination>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeamWithPagination&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.pagination, pagination) || other.pagination == pagination));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),pagination);

@override
String toString() {
  return 'TeamWithPagination(data: $data, pagination: $pagination)';
}


}

/// @nodoc
abstract mixin class _$TeamWithPaginationCopyWith<$Res> implements $TeamWithPaginationCopyWith<$Res> {
  factory _$TeamWithPaginationCopyWith(_TeamWithPagination value, $Res Function(_TeamWithPagination) _then) = __$TeamWithPaginationCopyWithImpl;
@override @useResult
$Res call({
 List<Team> data, Pagination pagination
});


@override $PaginationCopyWith<$Res> get pagination;

}
/// @nodoc
class __$TeamWithPaginationCopyWithImpl<$Res>
    implements _$TeamWithPaginationCopyWith<$Res> {
  __$TeamWithPaginationCopyWithImpl(this._self, this._then);

  final _TeamWithPagination _self;
  final $Res Function(_TeamWithPagination) _then;

/// Create a copy of TeamWithPagination
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,Object? pagination = null,}) {
  return _then(_TeamWithPagination(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<Team>,pagination: null == pagination ? _self.pagination : pagination // ignore: cast_nullable_to_non_nullable
as Pagination,
  ));
}

/// Create a copy of TeamWithPagination
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaginationCopyWith<$Res> get pagination {
  
  return $PaginationCopyWith<$Res>(_self.pagination, (value) {
    return _then(_self.copyWith(pagination: value));
  });
}
}

// dart format on
