// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'race_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RaceEvent {

 String get id; int get year; String get name;/// True for the edition whose results are read live from the timing system.
/// The results of the other editions never change.
 bool get isLive;/// Difference between the clock of the server and the clock of the device.
/// Adding it to the time of the device gives the time used by the timing data.
 Duration get clockOffset;/// Moment the server last received data from the timing system.
 DateTime get lastUpdatedAt;/// Interval at which the timing data changes: refreshing more often is useless.
 Duration get refreshInterval;/// Length of a lap in kilometers, null while no team completed a lap.
 double? get lapLengthKm; List<Race> get races;
/// Create a copy of RaceEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RaceEventCopyWith<RaceEvent> get copyWith => _$RaceEventCopyWithImpl<RaceEvent>(this as RaceEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RaceEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.year, year) || other.year == year)&&(identical(other.name, name) || other.name == name)&&(identical(other.isLive, isLive) || other.isLive == isLive)&&(identical(other.clockOffset, clockOffset) || other.clockOffset == clockOffset)&&(identical(other.lastUpdatedAt, lastUpdatedAt) || other.lastUpdatedAt == lastUpdatedAt)&&(identical(other.refreshInterval, refreshInterval) || other.refreshInterval == refreshInterval)&&(identical(other.lapLengthKm, lapLengthKm) || other.lapLengthKm == lapLengthKm)&&const DeepCollectionEquality().equals(other.races, races));
}


@override
int get hashCode => Object.hash(runtimeType,id,year,name,isLive,clockOffset,lastUpdatedAt,refreshInterval,lapLengthKm,const DeepCollectionEquality().hash(races));

@override
String toString() {
  return 'RaceEvent(id: $id, year: $year, name: $name, isLive: $isLive, clockOffset: $clockOffset, lastUpdatedAt: $lastUpdatedAt, refreshInterval: $refreshInterval, lapLengthKm: $lapLengthKm, races: $races)';
}


}

/// @nodoc
abstract mixin class $RaceEventCopyWith<$Res>  {
  factory $RaceEventCopyWith(RaceEvent value, $Res Function(RaceEvent) _then) = _$RaceEventCopyWithImpl;
@useResult
$Res call({
 String id, int year, String name, bool isLive, Duration clockOffset, DateTime lastUpdatedAt, Duration refreshInterval, double? lapLengthKm, List<Race> races
});




}
/// @nodoc
class _$RaceEventCopyWithImpl<$Res>
    implements $RaceEventCopyWith<$Res> {
  _$RaceEventCopyWithImpl(this._self, this._then);

  final RaceEvent _self;
  final $Res Function(RaceEvent) _then;

/// Create a copy of RaceEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? year = null,Object? name = null,Object? isLive = null,Object? clockOffset = null,Object? lastUpdatedAt = null,Object? refreshInterval = null,Object? lapLengthKm = freezed,Object? races = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isLive: null == isLive ? _self.isLive : isLive // ignore: cast_nullable_to_non_nullable
as bool,clockOffset: null == clockOffset ? _self.clockOffset : clockOffset // ignore: cast_nullable_to_non_nullable
as Duration,lastUpdatedAt: null == lastUpdatedAt ? _self.lastUpdatedAt : lastUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,refreshInterval: null == refreshInterval ? _self.refreshInterval : refreshInterval // ignore: cast_nullable_to_non_nullable
as Duration,lapLengthKm: freezed == lapLengthKm ? _self.lapLengthKm : lapLengthKm // ignore: cast_nullable_to_non_nullable
as double?,races: null == races ? _self.races : races // ignore: cast_nullable_to_non_nullable
as List<Race>,
  ));
}

}


/// Adds pattern-matching-related methods to [RaceEvent].
extension RaceEventPatterns on RaceEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RaceEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RaceEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RaceEvent value)  $default,){
final _that = this;
switch (_that) {
case _RaceEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RaceEvent value)?  $default,){
final _that = this;
switch (_that) {
case _RaceEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int year,  String name,  bool isLive,  Duration clockOffset,  DateTime lastUpdatedAt,  Duration refreshInterval,  double? lapLengthKm,  List<Race> races)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RaceEvent() when $default != null:
return $default(_that.id,_that.year,_that.name,_that.isLive,_that.clockOffset,_that.lastUpdatedAt,_that.refreshInterval,_that.lapLengthKm,_that.races);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int year,  String name,  bool isLive,  Duration clockOffset,  DateTime lastUpdatedAt,  Duration refreshInterval,  double? lapLengthKm,  List<Race> races)  $default,) {final _that = this;
switch (_that) {
case _RaceEvent():
return $default(_that.id,_that.year,_that.name,_that.isLive,_that.clockOffset,_that.lastUpdatedAt,_that.refreshInterval,_that.lapLengthKm,_that.races);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int year,  String name,  bool isLive,  Duration clockOffset,  DateTime lastUpdatedAt,  Duration refreshInterval,  double? lapLengthKm,  List<Race> races)?  $default,) {final _that = this;
switch (_that) {
case _RaceEvent() when $default != null:
return $default(_that.id,_that.year,_that.name,_that.isLive,_that.clockOffset,_that.lastUpdatedAt,_that.refreshInterval,_that.lapLengthKm,_that.races);case _:
  return null;

}
}

}

/// @nodoc


class _RaceEvent extends RaceEvent {
  const _RaceEvent({required this.id, required this.year, required this.name, required this.isLive, required this.clockOffset, required this.lastUpdatedAt, required this.refreshInterval, required this.lapLengthKm, required final  List<Race> races}): _races = races,super._();
  

@override final  String id;
@override final  int year;
@override final  String name;
/// True for the edition whose results are read live from the timing system.
/// The results of the other editions never change.
@override final  bool isLive;
/// Difference between the clock of the server and the clock of the device.
/// Adding it to the time of the device gives the time used by the timing data.
@override final  Duration clockOffset;
/// Moment the server last received data from the timing system.
@override final  DateTime lastUpdatedAt;
/// Interval at which the timing data changes: refreshing more often is useless.
@override final  Duration refreshInterval;
/// Length of a lap in kilometers, null while no team completed a lap.
@override final  double? lapLengthKm;
 final  List<Race> _races;
@override List<Race> get races {
  if (_races is EqualUnmodifiableListView) return _races;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_races);
}


/// Create a copy of RaceEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RaceEventCopyWith<_RaceEvent> get copyWith => __$RaceEventCopyWithImpl<_RaceEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RaceEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.year, year) || other.year == year)&&(identical(other.name, name) || other.name == name)&&(identical(other.isLive, isLive) || other.isLive == isLive)&&(identical(other.clockOffset, clockOffset) || other.clockOffset == clockOffset)&&(identical(other.lastUpdatedAt, lastUpdatedAt) || other.lastUpdatedAt == lastUpdatedAt)&&(identical(other.refreshInterval, refreshInterval) || other.refreshInterval == refreshInterval)&&(identical(other.lapLengthKm, lapLengthKm) || other.lapLengthKm == lapLengthKm)&&const DeepCollectionEquality().equals(other._races, _races));
}


@override
int get hashCode => Object.hash(runtimeType,id,year,name,isLive,clockOffset,lastUpdatedAt,refreshInterval,lapLengthKm,const DeepCollectionEquality().hash(_races));

@override
String toString() {
  return 'RaceEvent(id: $id, year: $year, name: $name, isLive: $isLive, clockOffset: $clockOffset, lastUpdatedAt: $lastUpdatedAt, refreshInterval: $refreshInterval, lapLengthKm: $lapLengthKm, races: $races)';
}


}

/// @nodoc
abstract mixin class _$RaceEventCopyWith<$Res> implements $RaceEventCopyWith<$Res> {
  factory _$RaceEventCopyWith(_RaceEvent value, $Res Function(_RaceEvent) _then) = __$RaceEventCopyWithImpl;
@override @useResult
$Res call({
 String id, int year, String name, bool isLive, Duration clockOffset, DateTime lastUpdatedAt, Duration refreshInterval, double? lapLengthKm, List<Race> races
});




}
/// @nodoc
class __$RaceEventCopyWithImpl<$Res>
    implements _$RaceEventCopyWith<$Res> {
  __$RaceEventCopyWithImpl(this._self, this._then);

  final _RaceEvent _self;
  final $Res Function(_RaceEvent) _then;

/// Create a copy of RaceEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? year = null,Object? name = null,Object? isLive = null,Object? clockOffset = null,Object? lastUpdatedAt = null,Object? refreshInterval = null,Object? lapLengthKm = freezed,Object? races = null,}) {
  return _then(_RaceEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isLive: null == isLive ? _self.isLive : isLive // ignore: cast_nullable_to_non_nullable
as bool,clockOffset: null == clockOffset ? _self.clockOffset : clockOffset // ignore: cast_nullable_to_non_nullable
as Duration,lastUpdatedAt: null == lastUpdatedAt ? _self.lastUpdatedAt : lastUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,refreshInterval: null == refreshInterval ? _self.refreshInterval : refreshInterval // ignore: cast_nullable_to_non_nullable
as Duration,lapLengthKm: freezed == lapLengthKm ? _self.lapLengthKm : lapLengthKm // ignore: cast_nullable_to_non_nullable
as double?,races: null == races ? _self._races : races // ignore: cast_nullable_to_non_nullable
as List<Race>,
  ));
}


}

// dart format on
