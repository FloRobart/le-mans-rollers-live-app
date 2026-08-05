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

 String get dossard; String get pidTeam; int get lapNumber; String get totalTime; String get lapTime;
/// Create a copy of LapDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LapDtoCopyWith<LapDto> get copyWith => _$LapDtoCopyWithImpl<LapDto>(this as LapDto, _$identity);

  /// Serializes this LapDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LapDto&&(identical(other.dossard, dossard) || other.dossard == dossard)&&(identical(other.pidTeam, pidTeam) || other.pidTeam == pidTeam)&&(identical(other.lapNumber, lapNumber) || other.lapNumber == lapNumber)&&(identical(other.totalTime, totalTime) || other.totalTime == totalTime)&&(identical(other.lapTime, lapTime) || other.lapTime == lapTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dossard,pidTeam,lapNumber,totalTime,lapTime);

@override
String toString() {
  return 'LapDto(dossard: $dossard, pidTeam: $pidTeam, lapNumber: $lapNumber, totalTime: $totalTime, lapTime: $lapTime)';
}


}

/// @nodoc
abstract mixin class $LapDtoCopyWith<$Res>  {
  factory $LapDtoCopyWith(LapDto value, $Res Function(LapDto) _then) = _$LapDtoCopyWithImpl;
@useResult
$Res call({
 String dossard, String pidTeam, int lapNumber, String totalTime, String lapTime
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
@pragma('vm:prefer-inline') @override $Res call({Object? dossard = null,Object? pidTeam = null,Object? lapNumber = null,Object? totalTime = null,Object? lapTime = null,}) {
  return _then(_self.copyWith(
dossard: null == dossard ? _self.dossard : dossard // ignore: cast_nullable_to_non_nullable
as String,pidTeam: null == pidTeam ? _self.pidTeam : pidTeam // ignore: cast_nullable_to_non_nullable
as String,lapNumber: null == lapNumber ? _self.lapNumber : lapNumber // ignore: cast_nullable_to_non_nullable
as int,totalTime: null == totalTime ? _self.totalTime : totalTime // ignore: cast_nullable_to_non_nullable
as String,lapTime: null == lapTime ? _self.lapTime : lapTime // ignore: cast_nullable_to_non_nullable
as String,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String dossard,  String pidTeam,  int lapNumber,  String totalTime,  String lapTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LapDto() when $default != null:
return $default(_that.dossard,_that.pidTeam,_that.lapNumber,_that.totalTime,_that.lapTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String dossard,  String pidTeam,  int lapNumber,  String totalTime,  String lapTime)  $default,) {final _that = this;
switch (_that) {
case _LapDto():
return $default(_that.dossard,_that.pidTeam,_that.lapNumber,_that.totalTime,_that.lapTime);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String dossard,  String pidTeam,  int lapNumber,  String totalTime,  String lapTime)?  $default,) {final _that = this;
switch (_that) {
case _LapDto() when $default != null:
return $default(_that.dossard,_that.pidTeam,_that.lapNumber,_that.totalTime,_that.lapTime);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LapDto implements LapDto {
  const _LapDto({required this.dossard, required this.pidTeam, required this.lapNumber, required this.totalTime, required this.lapTime});
  factory _LapDto.fromJson(Map<String, dynamic> json) => _$LapDtoFromJson(json);

@override final  String dossard;
@override final  String pidTeam;
@override final  int lapNumber;
@override final  String totalTime;
@override final  String lapTime;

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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LapDto&&(identical(other.dossard, dossard) || other.dossard == dossard)&&(identical(other.pidTeam, pidTeam) || other.pidTeam == pidTeam)&&(identical(other.lapNumber, lapNumber) || other.lapNumber == lapNumber)&&(identical(other.totalTime, totalTime) || other.totalTime == totalTime)&&(identical(other.lapTime, lapTime) || other.lapTime == lapTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dossard,pidTeam,lapNumber,totalTime,lapTime);

@override
String toString() {
  return 'LapDto(dossard: $dossard, pidTeam: $pidTeam, lapNumber: $lapNumber, totalTime: $totalTime, lapTime: $lapTime)';
}


}

/// @nodoc
abstract mixin class _$LapDtoCopyWith<$Res> implements $LapDtoCopyWith<$Res> {
  factory _$LapDtoCopyWith(_LapDto value, $Res Function(_LapDto) _then) = __$LapDtoCopyWithImpl;
@override @useResult
$Res call({
 String dossard, String pidTeam, int lapNumber, String totalTime, String lapTime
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
@override @pragma('vm:prefer-inline') $Res call({Object? dossard = null,Object? pidTeam = null,Object? lapNumber = null,Object? totalTime = null,Object? lapTime = null,}) {
  return _then(_LapDto(
dossard: null == dossard ? _self.dossard : dossard // ignore: cast_nullable_to_non_nullable
as String,pidTeam: null == pidTeam ? _self.pidTeam : pidTeam // ignore: cast_nullable_to_non_nullable
as String,lapNumber: null == lapNumber ? _self.lapNumber : lapNumber // ignore: cast_nullable_to_non_nullable
as int,totalTime: null == totalTime ? _self.totalTime : totalTime // ignore: cast_nullable_to_non_nullable
as String,lapTime: null == lapTime ? _self.lapTime : lapTime // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
