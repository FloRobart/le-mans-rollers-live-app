// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'live_edition_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LiveEditionDto {

 String get eventId; String get eventName;/// Formatted as "2026-07-11".
 String get raceDate; String get rankingUrl; String get lapsUrl; TimingState get timingState; int get teamsCount;
/// Create a copy of LiveEditionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LiveEditionDtoCopyWith<LiveEditionDto> get copyWith => _$LiveEditionDtoCopyWithImpl<LiveEditionDto>(this as LiveEditionDto, _$identity);

  /// Serializes this LiveEditionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveEditionDto&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.eventName, eventName) || other.eventName == eventName)&&(identical(other.raceDate, raceDate) || other.raceDate == raceDate)&&(identical(other.rankingUrl, rankingUrl) || other.rankingUrl == rankingUrl)&&(identical(other.lapsUrl, lapsUrl) || other.lapsUrl == lapsUrl)&&(identical(other.timingState, timingState) || other.timingState == timingState)&&(identical(other.teamsCount, teamsCount) || other.teamsCount == teamsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,eventId,eventName,raceDate,rankingUrl,lapsUrl,timingState,teamsCount);

@override
String toString() {
  return 'LiveEditionDto(eventId: $eventId, eventName: $eventName, raceDate: $raceDate, rankingUrl: $rankingUrl, lapsUrl: $lapsUrl, timingState: $timingState, teamsCount: $teamsCount)';
}


}

/// @nodoc
abstract mixin class $LiveEditionDtoCopyWith<$Res>  {
  factory $LiveEditionDtoCopyWith(LiveEditionDto value, $Res Function(LiveEditionDto) _then) = _$LiveEditionDtoCopyWithImpl;
@useResult
$Res call({
 String eventId, String eventName, String raceDate, String rankingUrl, String lapsUrl, TimingState timingState, int teamsCount
});




}
/// @nodoc
class _$LiveEditionDtoCopyWithImpl<$Res>
    implements $LiveEditionDtoCopyWith<$Res> {
  _$LiveEditionDtoCopyWithImpl(this._self, this._then);

  final LiveEditionDto _self;
  final $Res Function(LiveEditionDto) _then;

/// Create a copy of LiveEditionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventId = null,Object? eventName = null,Object? raceDate = null,Object? rankingUrl = null,Object? lapsUrl = null,Object? timingState = null,Object? teamsCount = null,}) {
  return _then(_self.copyWith(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,eventName: null == eventName ? _self.eventName : eventName // ignore: cast_nullable_to_non_nullable
as String,raceDate: null == raceDate ? _self.raceDate : raceDate // ignore: cast_nullable_to_non_nullable
as String,rankingUrl: null == rankingUrl ? _self.rankingUrl : rankingUrl // ignore: cast_nullable_to_non_nullable
as String,lapsUrl: null == lapsUrl ? _self.lapsUrl : lapsUrl // ignore: cast_nullable_to_non_nullable
as String,timingState: null == timingState ? _self.timingState : timingState // ignore: cast_nullable_to_non_nullable
as TimingState,teamsCount: null == teamsCount ? _self.teamsCount : teamsCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LiveEditionDto].
extension LiveEditionDtoPatterns on LiveEditionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LiveEditionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LiveEditionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LiveEditionDto value)  $default,){
final _that = this;
switch (_that) {
case _LiveEditionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LiveEditionDto value)?  $default,){
final _that = this;
switch (_that) {
case _LiveEditionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String eventId,  String eventName,  String raceDate,  String rankingUrl,  String lapsUrl,  TimingState timingState,  int teamsCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LiveEditionDto() when $default != null:
return $default(_that.eventId,_that.eventName,_that.raceDate,_that.rankingUrl,_that.lapsUrl,_that.timingState,_that.teamsCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String eventId,  String eventName,  String raceDate,  String rankingUrl,  String lapsUrl,  TimingState timingState,  int teamsCount)  $default,) {final _that = this;
switch (_that) {
case _LiveEditionDto():
return $default(_that.eventId,_that.eventName,_that.raceDate,_that.rankingUrl,_that.lapsUrl,_that.timingState,_that.teamsCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String eventId,  String eventName,  String raceDate,  String rankingUrl,  String lapsUrl,  TimingState timingState,  int teamsCount)?  $default,) {final _that = this;
switch (_that) {
case _LiveEditionDto() when $default != null:
return $default(_that.eventId,_that.eventName,_that.raceDate,_that.rankingUrl,_that.lapsUrl,_that.timingState,_that.teamsCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LiveEditionDto implements LiveEditionDto {
  const _LiveEditionDto({required this.eventId, required this.eventName, required this.raceDate, required this.rankingUrl, required this.lapsUrl, required this.timingState, required this.teamsCount});
  factory _LiveEditionDto.fromJson(Map<String, dynamic> json) => _$LiveEditionDtoFromJson(json);

@override final  String eventId;
@override final  String eventName;
/// Formatted as "2026-07-11".
@override final  String raceDate;
@override final  String rankingUrl;
@override final  String lapsUrl;
@override final  TimingState timingState;
@override final  int teamsCount;

/// Create a copy of LiveEditionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LiveEditionDtoCopyWith<_LiveEditionDto> get copyWith => __$LiveEditionDtoCopyWithImpl<_LiveEditionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LiveEditionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LiveEditionDto&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.eventName, eventName) || other.eventName == eventName)&&(identical(other.raceDate, raceDate) || other.raceDate == raceDate)&&(identical(other.rankingUrl, rankingUrl) || other.rankingUrl == rankingUrl)&&(identical(other.lapsUrl, lapsUrl) || other.lapsUrl == lapsUrl)&&(identical(other.timingState, timingState) || other.timingState == timingState)&&(identical(other.teamsCount, teamsCount) || other.teamsCount == teamsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,eventId,eventName,raceDate,rankingUrl,lapsUrl,timingState,teamsCount);

@override
String toString() {
  return 'LiveEditionDto(eventId: $eventId, eventName: $eventName, raceDate: $raceDate, rankingUrl: $rankingUrl, lapsUrl: $lapsUrl, timingState: $timingState, teamsCount: $teamsCount)';
}


}

/// @nodoc
abstract mixin class _$LiveEditionDtoCopyWith<$Res> implements $LiveEditionDtoCopyWith<$Res> {
  factory _$LiveEditionDtoCopyWith(_LiveEditionDto value, $Res Function(_LiveEditionDto) _then) = __$LiveEditionDtoCopyWithImpl;
@override @useResult
$Res call({
 String eventId, String eventName, String raceDate, String rankingUrl, String lapsUrl, TimingState timingState, int teamsCount
});




}
/// @nodoc
class __$LiveEditionDtoCopyWithImpl<$Res>
    implements _$LiveEditionDtoCopyWith<$Res> {
  __$LiveEditionDtoCopyWithImpl(this._self, this._then);

  final _LiveEditionDto _self;
  final $Res Function(_LiveEditionDto) _then;

/// Create a copy of LiveEditionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? eventName = null,Object? raceDate = null,Object? rankingUrl = null,Object? lapsUrl = null,Object? timingState = null,Object? teamsCount = null,}) {
  return _then(_LiveEditionDto(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,eventName: null == eventName ? _self.eventName : eventName // ignore: cast_nullable_to_non_nullable
as String,raceDate: null == raceDate ? _self.raceDate : raceDate // ignore: cast_nullable_to_non_nullable
as String,rankingUrl: null == rankingUrl ? _self.rankingUrl : rankingUrl // ignore: cast_nullable_to_non_nullable
as String,lapsUrl: null == lapsUrl ? _self.lapsUrl : lapsUrl // ignore: cast_nullable_to_non_nullable
as String,timingState: null == timingState ? _self.timingState : timingState // ignore: cast_nullable_to_non_nullable
as TimingState,teamsCount: null == teamsCount ? _self.teamsCount : teamsCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$LiveEditionSettingsDto {

 String get eventId; String get eventName; String get raceDate; String get rankingUrl; String get lapsUrl;
/// Create a copy of LiveEditionSettingsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LiveEditionSettingsDtoCopyWith<LiveEditionSettingsDto> get copyWith => _$LiveEditionSettingsDtoCopyWithImpl<LiveEditionSettingsDto>(this as LiveEditionSettingsDto, _$identity);

  /// Serializes this LiveEditionSettingsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveEditionSettingsDto&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.eventName, eventName) || other.eventName == eventName)&&(identical(other.raceDate, raceDate) || other.raceDate == raceDate)&&(identical(other.rankingUrl, rankingUrl) || other.rankingUrl == rankingUrl)&&(identical(other.lapsUrl, lapsUrl) || other.lapsUrl == lapsUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,eventId,eventName,raceDate,rankingUrl,lapsUrl);

@override
String toString() {
  return 'LiveEditionSettingsDto(eventId: $eventId, eventName: $eventName, raceDate: $raceDate, rankingUrl: $rankingUrl, lapsUrl: $lapsUrl)';
}


}

/// @nodoc
abstract mixin class $LiveEditionSettingsDtoCopyWith<$Res>  {
  factory $LiveEditionSettingsDtoCopyWith(LiveEditionSettingsDto value, $Res Function(LiveEditionSettingsDto) _then) = _$LiveEditionSettingsDtoCopyWithImpl;
@useResult
$Res call({
 String eventId, String eventName, String raceDate, String rankingUrl, String lapsUrl
});




}
/// @nodoc
class _$LiveEditionSettingsDtoCopyWithImpl<$Res>
    implements $LiveEditionSettingsDtoCopyWith<$Res> {
  _$LiveEditionSettingsDtoCopyWithImpl(this._self, this._then);

  final LiveEditionSettingsDto _self;
  final $Res Function(LiveEditionSettingsDto) _then;

/// Create a copy of LiveEditionSettingsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventId = null,Object? eventName = null,Object? raceDate = null,Object? rankingUrl = null,Object? lapsUrl = null,}) {
  return _then(_self.copyWith(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,eventName: null == eventName ? _self.eventName : eventName // ignore: cast_nullable_to_non_nullable
as String,raceDate: null == raceDate ? _self.raceDate : raceDate // ignore: cast_nullable_to_non_nullable
as String,rankingUrl: null == rankingUrl ? _self.rankingUrl : rankingUrl // ignore: cast_nullable_to_non_nullable
as String,lapsUrl: null == lapsUrl ? _self.lapsUrl : lapsUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LiveEditionSettingsDto].
extension LiveEditionSettingsDtoPatterns on LiveEditionSettingsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LiveEditionSettingsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LiveEditionSettingsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LiveEditionSettingsDto value)  $default,){
final _that = this;
switch (_that) {
case _LiveEditionSettingsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LiveEditionSettingsDto value)?  $default,){
final _that = this;
switch (_that) {
case _LiveEditionSettingsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String eventId,  String eventName,  String raceDate,  String rankingUrl,  String lapsUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LiveEditionSettingsDto() when $default != null:
return $default(_that.eventId,_that.eventName,_that.raceDate,_that.rankingUrl,_that.lapsUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String eventId,  String eventName,  String raceDate,  String rankingUrl,  String lapsUrl)  $default,) {final _that = this;
switch (_that) {
case _LiveEditionSettingsDto():
return $default(_that.eventId,_that.eventName,_that.raceDate,_that.rankingUrl,_that.lapsUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String eventId,  String eventName,  String raceDate,  String rankingUrl,  String lapsUrl)?  $default,) {final _that = this;
switch (_that) {
case _LiveEditionSettingsDto() when $default != null:
return $default(_that.eventId,_that.eventName,_that.raceDate,_that.rankingUrl,_that.lapsUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LiveEditionSettingsDto implements LiveEditionSettingsDto {
  const _LiveEditionSettingsDto({required this.eventId, required this.eventName, required this.raceDate, required this.rankingUrl, required this.lapsUrl});
  factory _LiveEditionSettingsDto.fromJson(Map<String, dynamic> json) => _$LiveEditionSettingsDtoFromJson(json);

@override final  String eventId;
@override final  String eventName;
@override final  String raceDate;
@override final  String rankingUrl;
@override final  String lapsUrl;

/// Create a copy of LiveEditionSettingsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LiveEditionSettingsDtoCopyWith<_LiveEditionSettingsDto> get copyWith => __$LiveEditionSettingsDtoCopyWithImpl<_LiveEditionSettingsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LiveEditionSettingsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LiveEditionSettingsDto&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.eventName, eventName) || other.eventName == eventName)&&(identical(other.raceDate, raceDate) || other.raceDate == raceDate)&&(identical(other.rankingUrl, rankingUrl) || other.rankingUrl == rankingUrl)&&(identical(other.lapsUrl, lapsUrl) || other.lapsUrl == lapsUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,eventId,eventName,raceDate,rankingUrl,lapsUrl);

@override
String toString() {
  return 'LiveEditionSettingsDto(eventId: $eventId, eventName: $eventName, raceDate: $raceDate, rankingUrl: $rankingUrl, lapsUrl: $lapsUrl)';
}


}

/// @nodoc
abstract mixin class _$LiveEditionSettingsDtoCopyWith<$Res> implements $LiveEditionSettingsDtoCopyWith<$Res> {
  factory _$LiveEditionSettingsDtoCopyWith(_LiveEditionSettingsDto value, $Res Function(_LiveEditionSettingsDto) _then) = __$LiveEditionSettingsDtoCopyWithImpl;
@override @useResult
$Res call({
 String eventId, String eventName, String raceDate, String rankingUrl, String lapsUrl
});




}
/// @nodoc
class __$LiveEditionSettingsDtoCopyWithImpl<$Res>
    implements _$LiveEditionSettingsDtoCopyWith<$Res> {
  __$LiveEditionSettingsDtoCopyWithImpl(this._self, this._then);

  final _LiveEditionSettingsDto _self;
  final $Res Function(_LiveEditionSettingsDto) _then;

/// Create a copy of LiveEditionSettingsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? eventName = null,Object? raceDate = null,Object? rankingUrl = null,Object? lapsUrl = null,}) {
  return _then(_LiveEditionSettingsDto(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,eventName: null == eventName ? _self.eventName : eventName // ignore: cast_nullable_to_non_nullable
as String,raceDate: null == raceDate ? _self.raceDate : raceDate // ignore: cast_nullable_to_non_nullable
as String,rankingUrl: null == rankingUrl ? _self.rankingUrl : rankingUrl // ignore: cast_nullable_to_non_nullable
as String,lapsUrl: null == lapsUrl ? _self.lapsUrl : lapsUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RaceresultListsDto {

 String get eventName; String? get raceDate; String get rankingUrl; String get lapsUrl;
/// Create a copy of RaceresultListsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RaceresultListsDtoCopyWith<RaceresultListsDto> get copyWith => _$RaceresultListsDtoCopyWithImpl<RaceresultListsDto>(this as RaceresultListsDto, _$identity);

  /// Serializes this RaceresultListsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RaceresultListsDto&&(identical(other.eventName, eventName) || other.eventName == eventName)&&(identical(other.raceDate, raceDate) || other.raceDate == raceDate)&&(identical(other.rankingUrl, rankingUrl) || other.rankingUrl == rankingUrl)&&(identical(other.lapsUrl, lapsUrl) || other.lapsUrl == lapsUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,eventName,raceDate,rankingUrl,lapsUrl);

@override
String toString() {
  return 'RaceresultListsDto(eventName: $eventName, raceDate: $raceDate, rankingUrl: $rankingUrl, lapsUrl: $lapsUrl)';
}


}

/// @nodoc
abstract mixin class $RaceresultListsDtoCopyWith<$Res>  {
  factory $RaceresultListsDtoCopyWith(RaceresultListsDto value, $Res Function(RaceresultListsDto) _then) = _$RaceresultListsDtoCopyWithImpl;
@useResult
$Res call({
 String eventName, String? raceDate, String rankingUrl, String lapsUrl
});




}
/// @nodoc
class _$RaceresultListsDtoCopyWithImpl<$Res>
    implements $RaceresultListsDtoCopyWith<$Res> {
  _$RaceresultListsDtoCopyWithImpl(this._self, this._then);

  final RaceresultListsDto _self;
  final $Res Function(RaceresultListsDto) _then;

/// Create a copy of RaceresultListsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventName = null,Object? raceDate = freezed,Object? rankingUrl = null,Object? lapsUrl = null,}) {
  return _then(_self.copyWith(
eventName: null == eventName ? _self.eventName : eventName // ignore: cast_nullable_to_non_nullable
as String,raceDate: freezed == raceDate ? _self.raceDate : raceDate // ignore: cast_nullable_to_non_nullable
as String?,rankingUrl: null == rankingUrl ? _self.rankingUrl : rankingUrl // ignore: cast_nullable_to_non_nullable
as String,lapsUrl: null == lapsUrl ? _self.lapsUrl : lapsUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RaceresultListsDto].
extension RaceresultListsDtoPatterns on RaceresultListsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RaceresultListsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RaceresultListsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RaceresultListsDto value)  $default,){
final _that = this;
switch (_that) {
case _RaceresultListsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RaceresultListsDto value)?  $default,){
final _that = this;
switch (_that) {
case _RaceresultListsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String eventName,  String? raceDate,  String rankingUrl,  String lapsUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RaceresultListsDto() when $default != null:
return $default(_that.eventName,_that.raceDate,_that.rankingUrl,_that.lapsUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String eventName,  String? raceDate,  String rankingUrl,  String lapsUrl)  $default,) {final _that = this;
switch (_that) {
case _RaceresultListsDto():
return $default(_that.eventName,_that.raceDate,_that.rankingUrl,_that.lapsUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String eventName,  String? raceDate,  String rankingUrl,  String lapsUrl)?  $default,) {final _that = this;
switch (_that) {
case _RaceresultListsDto() when $default != null:
return $default(_that.eventName,_that.raceDate,_that.rankingUrl,_that.lapsUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RaceresultListsDto implements RaceresultListsDto {
  const _RaceresultListsDto({required this.eventName, required this.raceDate, required this.rankingUrl, required this.lapsUrl});
  factory _RaceresultListsDto.fromJson(Map<String, dynamic> json) => _$RaceresultListsDtoFromJson(json);

@override final  String eventName;
@override final  String? raceDate;
@override final  String rankingUrl;
@override final  String lapsUrl;

/// Create a copy of RaceresultListsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RaceresultListsDtoCopyWith<_RaceresultListsDto> get copyWith => __$RaceresultListsDtoCopyWithImpl<_RaceresultListsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RaceresultListsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RaceresultListsDto&&(identical(other.eventName, eventName) || other.eventName == eventName)&&(identical(other.raceDate, raceDate) || other.raceDate == raceDate)&&(identical(other.rankingUrl, rankingUrl) || other.rankingUrl == rankingUrl)&&(identical(other.lapsUrl, lapsUrl) || other.lapsUrl == lapsUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,eventName,raceDate,rankingUrl,lapsUrl);

@override
String toString() {
  return 'RaceresultListsDto(eventName: $eventName, raceDate: $raceDate, rankingUrl: $rankingUrl, lapsUrl: $lapsUrl)';
}


}

/// @nodoc
abstract mixin class _$RaceresultListsDtoCopyWith<$Res> implements $RaceresultListsDtoCopyWith<$Res> {
  factory _$RaceresultListsDtoCopyWith(_RaceresultListsDto value, $Res Function(_RaceresultListsDto) _then) = __$RaceresultListsDtoCopyWithImpl;
@override @useResult
$Res call({
 String eventName, String? raceDate, String rankingUrl, String lapsUrl
});




}
/// @nodoc
class __$RaceresultListsDtoCopyWithImpl<$Res>
    implements _$RaceresultListsDtoCopyWith<$Res> {
  __$RaceresultListsDtoCopyWithImpl(this._self, this._then);

  final _RaceresultListsDto _self;
  final $Res Function(_RaceresultListsDto) _then;

/// Create a copy of RaceresultListsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventName = null,Object? raceDate = freezed,Object? rankingUrl = null,Object? lapsUrl = null,}) {
  return _then(_RaceresultListsDto(
eventName: null == eventName ? _self.eventName : eventName // ignore: cast_nullable_to_non_nullable
as String,raceDate: freezed == raceDate ? _self.raceDate : raceDate // ignore: cast_nullable_to_non_nullable
as String?,rankingUrl: null == rankingUrl ? _self.rankingUrl : rankingUrl // ignore: cast_nullable_to_non_nullable
as String,lapsUrl: null == lapsUrl ? _self.lapsUrl : lapsUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
