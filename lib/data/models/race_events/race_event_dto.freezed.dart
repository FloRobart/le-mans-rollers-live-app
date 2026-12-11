// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'race_event_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RaceDto {

 String get id; String? get startAt; int? get durationMs; int get teamsCount;
/// Create a copy of RaceDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RaceDtoCopyWith<RaceDto> get copyWith => _$RaceDtoCopyWithImpl<RaceDto>(this as RaceDto, _$identity);

  /// Serializes this RaceDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RaceDto&&(identical(other.id, id) || other.id == id)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.durationMs, durationMs) || other.durationMs == durationMs)&&(identical(other.teamsCount, teamsCount) || other.teamsCount == teamsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,startAt,durationMs,teamsCount);

@override
String toString() {
  return 'RaceDto(id: $id, startAt: $startAt, durationMs: $durationMs, teamsCount: $teamsCount)';
}


}

/// @nodoc
abstract mixin class $RaceDtoCopyWith<$Res>  {
  factory $RaceDtoCopyWith(RaceDto value, $Res Function(RaceDto) _then) = _$RaceDtoCopyWithImpl;
@useResult
$Res call({
 String id, String? startAt, int? durationMs, int teamsCount
});




}
/// @nodoc
class _$RaceDtoCopyWithImpl<$Res>
    implements $RaceDtoCopyWith<$Res> {
  _$RaceDtoCopyWithImpl(this._self, this._then);

  final RaceDto _self;
  final $Res Function(RaceDto) _then;

/// Create a copy of RaceDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? startAt = freezed,Object? durationMs = freezed,Object? teamsCount = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,startAt: freezed == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as String?,durationMs: freezed == durationMs ? _self.durationMs : durationMs // ignore: cast_nullable_to_non_nullable
as int?,teamsCount: null == teamsCount ? _self.teamsCount : teamsCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RaceDto].
extension RaceDtoPatterns on RaceDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RaceDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RaceDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RaceDto value)  $default,){
final _that = this;
switch (_that) {
case _RaceDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RaceDto value)?  $default,){
final _that = this;
switch (_that) {
case _RaceDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? startAt,  int? durationMs,  int teamsCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RaceDto() when $default != null:
return $default(_that.id,_that.startAt,_that.durationMs,_that.teamsCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? startAt,  int? durationMs,  int teamsCount)  $default,) {final _that = this;
switch (_that) {
case _RaceDto():
return $default(_that.id,_that.startAt,_that.durationMs,_that.teamsCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? startAt,  int? durationMs,  int teamsCount)?  $default,) {final _that = this;
switch (_that) {
case _RaceDto() when $default != null:
return $default(_that.id,_that.startAt,_that.durationMs,_that.teamsCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RaceDto implements RaceDto {
  const _RaceDto({required this.id, required this.startAt, required this.durationMs, required this.teamsCount});
  factory _RaceDto.fromJson(Map<String, dynamic> json) => _$RaceDtoFromJson(json);

@override final  String id;
@override final  String? startAt;
@override final  int? durationMs;
@override final  int teamsCount;

/// Create a copy of RaceDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RaceDtoCopyWith<_RaceDto> get copyWith => __$RaceDtoCopyWithImpl<_RaceDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RaceDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RaceDto&&(identical(other.id, id) || other.id == id)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.durationMs, durationMs) || other.durationMs == durationMs)&&(identical(other.teamsCount, teamsCount) || other.teamsCount == teamsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,startAt,durationMs,teamsCount);

@override
String toString() {
  return 'RaceDto(id: $id, startAt: $startAt, durationMs: $durationMs, teamsCount: $teamsCount)';
}


}

/// @nodoc
abstract mixin class _$RaceDtoCopyWith<$Res> implements $RaceDtoCopyWith<$Res> {
  factory _$RaceDtoCopyWith(_RaceDto value, $Res Function(_RaceDto) _then) = __$RaceDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String? startAt, int? durationMs, int teamsCount
});




}
/// @nodoc
class __$RaceDtoCopyWithImpl<$Res>
    implements _$RaceDtoCopyWith<$Res> {
  __$RaceDtoCopyWithImpl(this._self, this._then);

  final _RaceDto _self;
  final $Res Function(_RaceDto) _then;

/// Create a copy of RaceDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? startAt = freezed,Object? durationMs = freezed,Object? teamsCount = null,}) {
  return _then(_RaceDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,startAt: freezed == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as String?,durationMs: freezed == durationMs ? _self.durationMs : durationMs // ignore: cast_nullable_to_non_nullable
as int?,teamsCount: null == teamsCount ? _self.teamsCount : teamsCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$RaceEventDto {

 String get id; int get year; String get name; bool get isLive; String get serverTime; String get lastUpdatedAt; int get refreshIntervalSeconds; double? get lapLengthKm; List<RaceDto> get races;
/// Create a copy of RaceEventDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RaceEventDtoCopyWith<RaceEventDto> get copyWith => _$RaceEventDtoCopyWithImpl<RaceEventDto>(this as RaceEventDto, _$identity);

  /// Serializes this RaceEventDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RaceEventDto&&(identical(other.id, id) || other.id == id)&&(identical(other.year, year) || other.year == year)&&(identical(other.name, name) || other.name == name)&&(identical(other.isLive, isLive) || other.isLive == isLive)&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&(identical(other.lastUpdatedAt, lastUpdatedAt) || other.lastUpdatedAt == lastUpdatedAt)&&(identical(other.refreshIntervalSeconds, refreshIntervalSeconds) || other.refreshIntervalSeconds == refreshIntervalSeconds)&&(identical(other.lapLengthKm, lapLengthKm) || other.lapLengthKm == lapLengthKm)&&const DeepCollectionEquality().equals(other.races, races));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,year,name,isLive,serverTime,lastUpdatedAt,refreshIntervalSeconds,lapLengthKm,const DeepCollectionEquality().hash(races));

@override
String toString() {
  return 'RaceEventDto(id: $id, year: $year, name: $name, isLive: $isLive, serverTime: $serverTime, lastUpdatedAt: $lastUpdatedAt, refreshIntervalSeconds: $refreshIntervalSeconds, lapLengthKm: $lapLengthKm, races: $races)';
}


}

/// @nodoc
abstract mixin class $RaceEventDtoCopyWith<$Res>  {
  factory $RaceEventDtoCopyWith(RaceEventDto value, $Res Function(RaceEventDto) _then) = _$RaceEventDtoCopyWithImpl;
@useResult
$Res call({
 String id, int year, String name, bool isLive, String serverTime, String lastUpdatedAt, int refreshIntervalSeconds, double? lapLengthKm, List<RaceDto> races
});




}
/// @nodoc
class _$RaceEventDtoCopyWithImpl<$Res>
    implements $RaceEventDtoCopyWith<$Res> {
  _$RaceEventDtoCopyWithImpl(this._self, this._then);

  final RaceEventDto _self;
  final $Res Function(RaceEventDto) _then;

/// Create a copy of RaceEventDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? year = null,Object? name = null,Object? isLive = null,Object? serverTime = null,Object? lastUpdatedAt = null,Object? refreshIntervalSeconds = null,Object? lapLengthKm = freezed,Object? races = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isLive: null == isLive ? _self.isLive : isLive // ignore: cast_nullable_to_non_nullable
as bool,serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as String,lastUpdatedAt: null == lastUpdatedAt ? _self.lastUpdatedAt : lastUpdatedAt // ignore: cast_nullable_to_non_nullable
as String,refreshIntervalSeconds: null == refreshIntervalSeconds ? _self.refreshIntervalSeconds : refreshIntervalSeconds // ignore: cast_nullable_to_non_nullable
as int,lapLengthKm: freezed == lapLengthKm ? _self.lapLengthKm : lapLengthKm // ignore: cast_nullable_to_non_nullable
as double?,races: null == races ? _self.races : races // ignore: cast_nullable_to_non_nullable
as List<RaceDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [RaceEventDto].
extension RaceEventDtoPatterns on RaceEventDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RaceEventDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RaceEventDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RaceEventDto value)  $default,){
final _that = this;
switch (_that) {
case _RaceEventDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RaceEventDto value)?  $default,){
final _that = this;
switch (_that) {
case _RaceEventDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int year,  String name,  bool isLive,  String serverTime,  String lastUpdatedAt,  int refreshIntervalSeconds,  double? lapLengthKm,  List<RaceDto> races)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RaceEventDto() when $default != null:
return $default(_that.id,_that.year,_that.name,_that.isLive,_that.serverTime,_that.lastUpdatedAt,_that.refreshIntervalSeconds,_that.lapLengthKm,_that.races);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int year,  String name,  bool isLive,  String serverTime,  String lastUpdatedAt,  int refreshIntervalSeconds,  double? lapLengthKm,  List<RaceDto> races)  $default,) {final _that = this;
switch (_that) {
case _RaceEventDto():
return $default(_that.id,_that.year,_that.name,_that.isLive,_that.serverTime,_that.lastUpdatedAt,_that.refreshIntervalSeconds,_that.lapLengthKm,_that.races);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int year,  String name,  bool isLive,  String serverTime,  String lastUpdatedAt,  int refreshIntervalSeconds,  double? lapLengthKm,  List<RaceDto> races)?  $default,) {final _that = this;
switch (_that) {
case _RaceEventDto() when $default != null:
return $default(_that.id,_that.year,_that.name,_that.isLive,_that.serverTime,_that.lastUpdatedAt,_that.refreshIntervalSeconds,_that.lapLengthKm,_that.races);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RaceEventDto implements RaceEventDto {
  const _RaceEventDto({required this.id, required this.year, required this.name, required this.isLive, required this.serverTime, required this.lastUpdatedAt, required this.refreshIntervalSeconds, required this.lapLengthKm, required final  List<RaceDto> races}): _races = races;
  factory _RaceEventDto.fromJson(Map<String, dynamic> json) => _$RaceEventDtoFromJson(json);

@override final  String id;
@override final  int year;
@override final  String name;
@override final  bool isLive;
@override final  String serverTime;
@override final  String lastUpdatedAt;
@override final  int refreshIntervalSeconds;
@override final  double? lapLengthKm;
 final  List<RaceDto> _races;
@override List<RaceDto> get races {
  if (_races is EqualUnmodifiableListView) return _races;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_races);
}


/// Create a copy of RaceEventDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RaceEventDtoCopyWith<_RaceEventDto> get copyWith => __$RaceEventDtoCopyWithImpl<_RaceEventDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RaceEventDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RaceEventDto&&(identical(other.id, id) || other.id == id)&&(identical(other.year, year) || other.year == year)&&(identical(other.name, name) || other.name == name)&&(identical(other.isLive, isLive) || other.isLive == isLive)&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&(identical(other.lastUpdatedAt, lastUpdatedAt) || other.lastUpdatedAt == lastUpdatedAt)&&(identical(other.refreshIntervalSeconds, refreshIntervalSeconds) || other.refreshIntervalSeconds == refreshIntervalSeconds)&&(identical(other.lapLengthKm, lapLengthKm) || other.lapLengthKm == lapLengthKm)&&const DeepCollectionEquality().equals(other._races, _races));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,year,name,isLive,serverTime,lastUpdatedAt,refreshIntervalSeconds,lapLengthKm,const DeepCollectionEquality().hash(_races));

@override
String toString() {
  return 'RaceEventDto(id: $id, year: $year, name: $name, isLive: $isLive, serverTime: $serverTime, lastUpdatedAt: $lastUpdatedAt, refreshIntervalSeconds: $refreshIntervalSeconds, lapLengthKm: $lapLengthKm, races: $races)';
}


}

/// @nodoc
abstract mixin class _$RaceEventDtoCopyWith<$Res> implements $RaceEventDtoCopyWith<$Res> {
  factory _$RaceEventDtoCopyWith(_RaceEventDto value, $Res Function(_RaceEventDto) _then) = __$RaceEventDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, int year, String name, bool isLive, String serverTime, String lastUpdatedAt, int refreshIntervalSeconds, double? lapLengthKm, List<RaceDto> races
});




}
/// @nodoc
class __$RaceEventDtoCopyWithImpl<$Res>
    implements _$RaceEventDtoCopyWith<$Res> {
  __$RaceEventDtoCopyWithImpl(this._self, this._then);

  final _RaceEventDto _self;
  final $Res Function(_RaceEventDto) _then;

/// Create a copy of RaceEventDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? year = null,Object? name = null,Object? isLive = null,Object? serverTime = null,Object? lastUpdatedAt = null,Object? refreshIntervalSeconds = null,Object? lapLengthKm = freezed,Object? races = null,}) {
  return _then(_RaceEventDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isLive: null == isLive ? _self.isLive : isLive // ignore: cast_nullable_to_non_nullable
as bool,serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as String,lastUpdatedAt: null == lastUpdatedAt ? _self.lastUpdatedAt : lastUpdatedAt // ignore: cast_nullable_to_non_nullable
as String,refreshIntervalSeconds: null == refreshIntervalSeconds ? _self.refreshIntervalSeconds : refreshIntervalSeconds // ignore: cast_nullable_to_non_nullable
as int,lapLengthKm: freezed == lapLengthKm ? _self.lapLengthKm : lapLengthKm // ignore: cast_nullable_to_non_nullable
as double?,races: null == races ? _self._races : races // ignore: cast_nullable_to_non_nullable
as List<RaceDto>,
  ));
}


}

// dart format on
