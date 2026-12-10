// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lap.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Lap {

 int get lapNumber;/// Moment the team crossed the line at the end of the lap.
 DateTime get passageAt;/// Duration of the lap, null when the timing system cannot tell it.
 Duration? get lapTime;
/// Create a copy of Lap
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LapCopyWith<Lap> get copyWith => _$LapCopyWithImpl<Lap>(this as Lap, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Lap&&(identical(other.lapNumber, lapNumber) || other.lapNumber == lapNumber)&&(identical(other.passageAt, passageAt) || other.passageAt == passageAt)&&(identical(other.lapTime, lapTime) || other.lapTime == lapTime));
}


@override
int get hashCode => Object.hash(runtimeType,lapNumber,passageAt,lapTime);

@override
String toString() {
  return 'Lap(lapNumber: $lapNumber, passageAt: $passageAt, lapTime: $lapTime)';
}


}

/// @nodoc
abstract mixin class $LapCopyWith<$Res>  {
  factory $LapCopyWith(Lap value, $Res Function(Lap) _then) = _$LapCopyWithImpl;
@useResult
$Res call({
 int lapNumber, DateTime passageAt, Duration? lapTime
});




}
/// @nodoc
class _$LapCopyWithImpl<$Res>
    implements $LapCopyWith<$Res> {
  _$LapCopyWithImpl(this._self, this._then);

  final Lap _self;
  final $Res Function(Lap) _then;

/// Create a copy of Lap
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lapNumber = null,Object? passageAt = null,Object? lapTime = freezed,}) {
  return _then(_self.copyWith(
lapNumber: null == lapNumber ? _self.lapNumber : lapNumber // ignore: cast_nullable_to_non_nullable
as int,passageAt: null == passageAt ? _self.passageAt : passageAt // ignore: cast_nullable_to_non_nullable
as DateTime,lapTime: freezed == lapTime ? _self.lapTime : lapTime // ignore: cast_nullable_to_non_nullable
as Duration?,
  ));
}

}


/// Adds pattern-matching-related methods to [Lap].
extension LapPatterns on Lap {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Lap value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Lap() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Lap value)  $default,){
final _that = this;
switch (_that) {
case _Lap():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Lap value)?  $default,){
final _that = this;
switch (_that) {
case _Lap() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int lapNumber,  DateTime passageAt,  Duration? lapTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Lap() when $default != null:
return $default(_that.lapNumber,_that.passageAt,_that.lapTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int lapNumber,  DateTime passageAt,  Duration? lapTime)  $default,) {final _that = this;
switch (_that) {
case _Lap():
return $default(_that.lapNumber,_that.passageAt,_that.lapTime);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int lapNumber,  DateTime passageAt,  Duration? lapTime)?  $default,) {final _that = this;
switch (_that) {
case _Lap() when $default != null:
return $default(_that.lapNumber,_that.passageAt,_that.lapTime);case _:
  return null;

}
}

}

/// @nodoc


class _Lap implements Lap {
  const _Lap({required this.lapNumber, required this.passageAt, required this.lapTime});
  

@override final  int lapNumber;
/// Moment the team crossed the line at the end of the lap.
@override final  DateTime passageAt;
/// Duration of the lap, null when the timing system cannot tell it.
@override final  Duration? lapTime;

/// Create a copy of Lap
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LapCopyWith<_Lap> get copyWith => __$LapCopyWithImpl<_Lap>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Lap&&(identical(other.lapNumber, lapNumber) || other.lapNumber == lapNumber)&&(identical(other.passageAt, passageAt) || other.passageAt == passageAt)&&(identical(other.lapTime, lapTime) || other.lapTime == lapTime));
}


@override
int get hashCode => Object.hash(runtimeType,lapNumber,passageAt,lapTime);

@override
String toString() {
  return 'Lap(lapNumber: $lapNumber, passageAt: $passageAt, lapTime: $lapTime)';
}


}

/// @nodoc
abstract mixin class _$LapCopyWith<$Res> implements $LapCopyWith<$Res> {
  factory _$LapCopyWith(_Lap value, $Res Function(_Lap) _then) = __$LapCopyWithImpl;
@override @useResult
$Res call({
 int lapNumber, DateTime passageAt, Duration? lapTime
});




}
/// @nodoc
class __$LapCopyWithImpl<$Res>
    implements _$LapCopyWith<$Res> {
  __$LapCopyWithImpl(this._self, this._then);

  final _Lap _self;
  final $Res Function(_Lap) _then;

/// Create a copy of Lap
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lapNumber = null,Object? passageAt = null,Object? lapTime = freezed,}) {
  return _then(_Lap(
lapNumber: null == lapNumber ? _self.lapNumber : lapNumber // ignore: cast_nullable_to_non_nullable
as int,passageAt: null == passageAt ? _self.passageAt : passageAt // ignore: cast_nullable_to_non_nullable
as DateTime,lapTime: freezed == lapTime ? _self.lapTime : lapTime // ignore: cast_nullable_to_non_nullable
as Duration?,
  ));
}


}

// dart format on
