// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'edition_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EditionDto {

 int get year; String get name; bool get isLive;
/// Create a copy of EditionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditionDtoCopyWith<EditionDto> get copyWith => _$EditionDtoCopyWithImpl<EditionDto>(this as EditionDto, _$identity);

  /// Serializes this EditionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditionDto&&(identical(other.year, year) || other.year == year)&&(identical(other.name, name) || other.name == name)&&(identical(other.isLive, isLive) || other.isLive == isLive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,year,name,isLive);

@override
String toString() {
  return 'EditionDto(year: $year, name: $name, isLive: $isLive)';
}


}

/// @nodoc
abstract mixin class $EditionDtoCopyWith<$Res>  {
  factory $EditionDtoCopyWith(EditionDto value, $Res Function(EditionDto) _then) = _$EditionDtoCopyWithImpl;
@useResult
$Res call({
 int year, String name, bool isLive
});




}
/// @nodoc
class _$EditionDtoCopyWithImpl<$Res>
    implements $EditionDtoCopyWith<$Res> {
  _$EditionDtoCopyWithImpl(this._self, this._then);

  final EditionDto _self;
  final $Res Function(EditionDto) _then;

/// Create a copy of EditionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? year = null,Object? name = null,Object? isLive = null,}) {
  return _then(_self.copyWith(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isLive: null == isLive ? _self.isLive : isLive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [EditionDto].
extension EditionDtoPatterns on EditionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EditionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EditionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EditionDto value)  $default,){
final _that = this;
switch (_that) {
case _EditionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EditionDto value)?  $default,){
final _that = this;
switch (_that) {
case _EditionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int year,  String name,  bool isLive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EditionDto() when $default != null:
return $default(_that.year,_that.name,_that.isLive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int year,  String name,  bool isLive)  $default,) {final _that = this;
switch (_that) {
case _EditionDto():
return $default(_that.year,_that.name,_that.isLive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int year,  String name,  bool isLive)?  $default,) {final _that = this;
switch (_that) {
case _EditionDto() when $default != null:
return $default(_that.year,_that.name,_that.isLive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EditionDto implements EditionDto {
  const _EditionDto({required this.year, required this.name, required this.isLive});
  factory _EditionDto.fromJson(Map<String, dynamic> json) => _$EditionDtoFromJson(json);

@override final  int year;
@override final  String name;
@override final  bool isLive;

/// Create a copy of EditionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EditionDtoCopyWith<_EditionDto> get copyWith => __$EditionDtoCopyWithImpl<_EditionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EditionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EditionDto&&(identical(other.year, year) || other.year == year)&&(identical(other.name, name) || other.name == name)&&(identical(other.isLive, isLive) || other.isLive == isLive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,year,name,isLive);

@override
String toString() {
  return 'EditionDto(year: $year, name: $name, isLive: $isLive)';
}


}

/// @nodoc
abstract mixin class _$EditionDtoCopyWith<$Res> implements $EditionDtoCopyWith<$Res> {
  factory _$EditionDtoCopyWith(_EditionDto value, $Res Function(_EditionDto) _then) = __$EditionDtoCopyWithImpl;
@override @useResult
$Res call({
 int year, String name, bool isLive
});




}
/// @nodoc
class __$EditionDtoCopyWithImpl<$Res>
    implements _$EditionDtoCopyWith<$Res> {
  __$EditionDtoCopyWithImpl(this._self, this._then);

  final _EditionDto _self;
  final $Res Function(_EditionDto) _then;

/// Create a copy of EditionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? year = null,Object? name = null,Object? isLive = null,}) {
  return _then(_EditionDto(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isLive: null == isLive ? _self.isLive : isLive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$EditionsDto {

 List<EditionDto> get data;
/// Create a copy of EditionsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditionsDtoCopyWith<EditionsDto> get copyWith => _$EditionsDtoCopyWithImpl<EditionsDto>(this as EditionsDto, _$identity);

  /// Serializes this EditionsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditionsDto&&const DeepCollectionEquality().equals(other.data, data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'EditionsDto(data: $data)';
}


}

/// @nodoc
abstract mixin class $EditionsDtoCopyWith<$Res>  {
  factory $EditionsDtoCopyWith(EditionsDto value, $Res Function(EditionsDto) _then) = _$EditionsDtoCopyWithImpl;
@useResult
$Res call({
 List<EditionDto> data
});




}
/// @nodoc
class _$EditionsDtoCopyWithImpl<$Res>
    implements $EditionsDtoCopyWith<$Res> {
  _$EditionsDtoCopyWithImpl(this._self, this._then);

  final EditionsDto _self;
  final $Res Function(EditionsDto) _then;

/// Create a copy of EditionsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,}) {
  return _then(_self.copyWith(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<EditionDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [EditionsDto].
extension EditionsDtoPatterns on EditionsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EditionsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EditionsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EditionsDto value)  $default,){
final _that = this;
switch (_that) {
case _EditionsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EditionsDto value)?  $default,){
final _that = this;
switch (_that) {
case _EditionsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<EditionDto> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EditionsDto() when $default != null:
return $default(_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<EditionDto> data)  $default,) {final _that = this;
switch (_that) {
case _EditionsDto():
return $default(_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<EditionDto> data)?  $default,) {final _that = this;
switch (_that) {
case _EditionsDto() when $default != null:
return $default(_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EditionsDto implements EditionsDto {
  const _EditionsDto({required final  List<EditionDto> data}): _data = data;
  factory _EditionsDto.fromJson(Map<String, dynamic> json) => _$EditionsDtoFromJson(json);

 final  List<EditionDto> _data;
@override List<EditionDto> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}


/// Create a copy of EditionsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EditionsDtoCopyWith<_EditionsDto> get copyWith => __$EditionsDtoCopyWithImpl<_EditionsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EditionsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EditionsDto&&const DeepCollectionEquality().equals(other._data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data));

@override
String toString() {
  return 'EditionsDto(data: $data)';
}


}

/// @nodoc
abstract mixin class _$EditionsDtoCopyWith<$Res> implements $EditionsDtoCopyWith<$Res> {
  factory _$EditionsDtoCopyWith(_EditionsDto value, $Res Function(_EditionsDto) _then) = __$EditionsDtoCopyWithImpl;
@override @useResult
$Res call({
 List<EditionDto> data
});




}
/// @nodoc
class __$EditionsDtoCopyWithImpl<$Res>
    implements _$EditionsDtoCopyWith<$Res> {
  __$EditionsDtoCopyWithImpl(this._self, this._then);

  final _EditionsDto _self;
  final $Res Function(_EditionsDto) _then;

/// Create a copy of EditionsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_EditionsDto(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<EditionDto>,
  ));
}


}

// dart format on
