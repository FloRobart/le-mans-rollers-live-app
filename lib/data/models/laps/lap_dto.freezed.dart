// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lap_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LapDto {

 int get lapNumber; String get passageAt; int? get lapTimeMs;
/// Create a copy of LapDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LapDtoCopyWith<LapDto> get copyWith => _$LapDtoCopyWithImpl<LapDto>(this as LapDto, _$identity);

  /// Serializes this LapDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LapDto&&(identical(other.lapNumber, lapNumber) || other.lapNumber == lapNumber)&&(identical(other.passageAt, passageAt) || other.passageAt == passageAt)&&(identical(other.lapTimeMs, lapTimeMs) || other.lapTimeMs == lapTimeMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lapNumber,passageAt,lapTimeMs);

@override
String toString() {
  return 'LapDto(lapNumber: $lapNumber, passageAt: $passageAt, lapTimeMs: $lapTimeMs)';
}


}

/// @nodoc
abstract mixin class $LapDtoCopyWith<$Res>  {
  factory $LapDtoCopyWith(LapDto value, $Res Function(LapDto) _then) = _$LapDtoCopyWithImpl;
@useResult
$Res call({
 int lapNumber, String passageAt, int? lapTimeMs
});




}
/// @nodoc
class _$LapDtoCopyWithImpl<$Res>
    implements $LapDtoCopyWith<$Res> {
  _$LapDtoCopyWithImpl(this._self, this._then);

  final LapDto _self;
  final $Res Function(LapDto) _then;

/// Create a copy of LapDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lapNumber = null,Object? passageAt = null,Object? lapTimeMs = freezed,}) {
  return _then(_self.copyWith(
lapNumber: null == lapNumber ? _self.lapNumber : lapNumber // ignore: cast_nullable_to_non_nullable
as int,passageAt: null == passageAt ? _self.passageAt : passageAt // ignore: cast_nullable_to_non_nullable
as String,lapTimeMs: freezed == lapTimeMs ? _self.lapTimeMs : lapTimeMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [LapDto].
extension LapDtoPatterns on LapDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LapDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LapDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LapDto value)  $default,){
final _that = this;
switch (_that) {
case _LapDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LapDto value)?  $default,){
final _that = this;
switch (_that) {
case _LapDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int lapNumber,  String passageAt,  int? lapTimeMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LapDto() when $default != null:
return $default(_that.lapNumber,_that.passageAt,_that.lapTimeMs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int lapNumber,  String passageAt,  int? lapTimeMs)  $default,) {final _that = this;
switch (_that) {
case _LapDto():
return $default(_that.lapNumber,_that.passageAt,_that.lapTimeMs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int lapNumber,  String passageAt,  int? lapTimeMs)?  $default,) {final _that = this;
switch (_that) {
case _LapDto() when $default != null:
return $default(_that.lapNumber,_that.passageAt,_that.lapTimeMs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LapDto implements LapDto {
  const _LapDto({required this.lapNumber, required this.passageAt, required this.lapTimeMs});
  factory _LapDto.fromJson(Map<String, dynamic> json) => _$LapDtoFromJson(json);

@override final  int lapNumber;
@override final  String passageAt;
@override final  int? lapTimeMs;

/// Create a copy of LapDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LapDtoCopyWith<_LapDto> get copyWith => __$LapDtoCopyWithImpl<_LapDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LapDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LapDto&&(identical(other.lapNumber, lapNumber) || other.lapNumber == lapNumber)&&(identical(other.passageAt, passageAt) || other.passageAt == passageAt)&&(identical(other.lapTimeMs, lapTimeMs) || other.lapTimeMs == lapTimeMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lapNumber,passageAt,lapTimeMs);

@override
String toString() {
  return 'LapDto(lapNumber: $lapNumber, passageAt: $passageAt, lapTimeMs: $lapTimeMs)';
}


}

/// @nodoc
abstract mixin class _$LapDtoCopyWith<$Res> implements $LapDtoCopyWith<$Res> {
  factory _$LapDtoCopyWith(_LapDto value, $Res Function(_LapDto) _then) = __$LapDtoCopyWithImpl;
@override @useResult
$Res call({
 int lapNumber, String passageAt, int? lapTimeMs
});




}
/// @nodoc
class __$LapDtoCopyWithImpl<$Res>
    implements _$LapDtoCopyWith<$Res> {
  __$LapDtoCopyWithImpl(this._self, this._then);

  final _LapDto _self;
  final $Res Function(_LapDto) _then;

/// Create a copy of LapDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lapNumber = null,Object? passageAt = null,Object? lapTimeMs = freezed,}) {
  return _then(_LapDto(
lapNumber: null == lapNumber ? _self.lapNumber : lapNumber // ignore: cast_nullable_to_non_nullable
as int,passageAt: null == passageAt ? _self.passageAt : passageAt // ignore: cast_nullable_to_non_nullable
as String,lapTimeMs: freezed == lapTimeMs ? _self.lapTimeMs : lapTimeMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
