// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'live_edition.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LiveEditionSettings {

/// Identifier under which the favorites are stored, different for each edition.
 String get eventId; String get eventName;/// Day of the start of the race. Its year identifies the edition.
 DateTime get raceDate; String get rankingUrl;/// Empty while the timing company does not publish the laps.
 String get lapsUrl;
/// Create a copy of LiveEditionSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LiveEditionSettingsCopyWith<LiveEditionSettings> get copyWith => _$LiveEditionSettingsCopyWithImpl<LiveEditionSettings>(this as LiveEditionSettings, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveEditionSettings&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.eventName, eventName) || other.eventName == eventName)&&(identical(other.raceDate, raceDate) || other.raceDate == raceDate)&&(identical(other.rankingUrl, rankingUrl) || other.rankingUrl == rankingUrl)&&(identical(other.lapsUrl, lapsUrl) || other.lapsUrl == lapsUrl));
}


@override
int get hashCode => Object.hash(runtimeType,eventId,eventName,raceDate,rankingUrl,lapsUrl);

@override
String toString() {
  return 'LiveEditionSettings(eventId: $eventId, eventName: $eventName, raceDate: $raceDate, rankingUrl: $rankingUrl, lapsUrl: $lapsUrl)';
}


}

/// @nodoc
abstract mixin class $LiveEditionSettingsCopyWith<$Res>  {
  factory $LiveEditionSettingsCopyWith(LiveEditionSettings value, $Res Function(LiveEditionSettings) _then) = _$LiveEditionSettingsCopyWithImpl;
@useResult
$Res call({
 String eventId, String eventName, DateTime raceDate, String rankingUrl, String lapsUrl
});




}
/// @nodoc
class _$LiveEditionSettingsCopyWithImpl<$Res>
    implements $LiveEditionSettingsCopyWith<$Res> {
  _$LiveEditionSettingsCopyWithImpl(this._self, this._then);

  final LiveEditionSettings _self;
  final $Res Function(LiveEditionSettings) _then;

/// Create a copy of LiveEditionSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventId = null,Object? eventName = null,Object? raceDate = null,Object? rankingUrl = null,Object? lapsUrl = null,}) {
  return _then(_self.copyWith(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,eventName: null == eventName ? _self.eventName : eventName // ignore: cast_nullable_to_non_nullable
as String,raceDate: null == raceDate ? _self.raceDate : raceDate // ignore: cast_nullable_to_non_nullable
as DateTime,rankingUrl: null == rankingUrl ? _self.rankingUrl : rankingUrl // ignore: cast_nullable_to_non_nullable
as String,lapsUrl: null == lapsUrl ? _self.lapsUrl : lapsUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LiveEditionSettings].
extension LiveEditionSettingsPatterns on LiveEditionSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LiveEditionSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LiveEditionSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LiveEditionSettings value)  $default,){
final _that = this;
switch (_that) {
case _LiveEditionSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LiveEditionSettings value)?  $default,){
final _that = this;
switch (_that) {
case _LiveEditionSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String eventId,  String eventName,  DateTime raceDate,  String rankingUrl,  String lapsUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LiveEditionSettings() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String eventId,  String eventName,  DateTime raceDate,  String rankingUrl,  String lapsUrl)  $default,) {final _that = this;
switch (_that) {
case _LiveEditionSettings():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String eventId,  String eventName,  DateTime raceDate,  String rankingUrl,  String lapsUrl)?  $default,) {final _that = this;
switch (_that) {
case _LiveEditionSettings() when $default != null:
return $default(_that.eventId,_that.eventName,_that.raceDate,_that.rankingUrl,_that.lapsUrl);case _:
  return null;

}
}

}

/// @nodoc


class _LiveEditionSettings implements LiveEditionSettings {
  const _LiveEditionSettings({required this.eventId, required this.eventName, required this.raceDate, required this.rankingUrl, required this.lapsUrl});
  

/// Identifier under which the favorites are stored, different for each edition.
@override final  String eventId;
@override final  String eventName;
/// Day of the start of the race. Its year identifies the edition.
@override final  DateTime raceDate;
@override final  String rankingUrl;
/// Empty while the timing company does not publish the laps.
@override final  String lapsUrl;

/// Create a copy of LiveEditionSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LiveEditionSettingsCopyWith<_LiveEditionSettings> get copyWith => __$LiveEditionSettingsCopyWithImpl<_LiveEditionSettings>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LiveEditionSettings&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.eventName, eventName) || other.eventName == eventName)&&(identical(other.raceDate, raceDate) || other.raceDate == raceDate)&&(identical(other.rankingUrl, rankingUrl) || other.rankingUrl == rankingUrl)&&(identical(other.lapsUrl, lapsUrl) || other.lapsUrl == lapsUrl));
}


@override
int get hashCode => Object.hash(runtimeType,eventId,eventName,raceDate,rankingUrl,lapsUrl);

@override
String toString() {
  return 'LiveEditionSettings(eventId: $eventId, eventName: $eventName, raceDate: $raceDate, rankingUrl: $rankingUrl, lapsUrl: $lapsUrl)';
}


}

/// @nodoc
abstract mixin class _$LiveEditionSettingsCopyWith<$Res> implements $LiveEditionSettingsCopyWith<$Res> {
  factory _$LiveEditionSettingsCopyWith(_LiveEditionSettings value, $Res Function(_LiveEditionSettings) _then) = __$LiveEditionSettingsCopyWithImpl;
@override @useResult
$Res call({
 String eventId, String eventName, DateTime raceDate, String rankingUrl, String lapsUrl
});




}
/// @nodoc
class __$LiveEditionSettingsCopyWithImpl<$Res>
    implements _$LiveEditionSettingsCopyWith<$Res> {
  __$LiveEditionSettingsCopyWithImpl(this._self, this._then);

  final _LiveEditionSettings _self;
  final $Res Function(_LiveEditionSettings) _then;

/// Create a copy of LiveEditionSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? eventName = null,Object? raceDate = null,Object? rankingUrl = null,Object? lapsUrl = null,}) {
  return _then(_LiveEditionSettings(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,eventName: null == eventName ? _self.eventName : eventName // ignore: cast_nullable_to_non_nullable
as String,raceDate: null == raceDate ? _self.raceDate : raceDate // ignore: cast_nullable_to_non_nullable
as DateTime,rankingUrl: null == rankingUrl ? _self.rankingUrl : rankingUrl // ignore: cast_nullable_to_non_nullable
as String,lapsUrl: null == lapsUrl ? _self.lapsUrl : lapsUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$LiveEdition {

 LiveEditionSettings get settings; TimingState get timingState;/// Number of teams in the ranking of the timing system, 0 when it is not read.
 int get teamsCount;
/// Create a copy of LiveEdition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LiveEditionCopyWith<LiveEdition> get copyWith => _$LiveEditionCopyWithImpl<LiveEdition>(this as LiveEdition, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveEdition&&(identical(other.settings, settings) || other.settings == settings)&&(identical(other.timingState, timingState) || other.timingState == timingState)&&(identical(other.teamsCount, teamsCount) || other.teamsCount == teamsCount));
}


@override
int get hashCode => Object.hash(runtimeType,settings,timingState,teamsCount);

@override
String toString() {
  return 'LiveEdition(settings: $settings, timingState: $timingState, teamsCount: $teamsCount)';
}


}

/// @nodoc
abstract mixin class $LiveEditionCopyWith<$Res>  {
  factory $LiveEditionCopyWith(LiveEdition value, $Res Function(LiveEdition) _then) = _$LiveEditionCopyWithImpl;
@useResult
$Res call({
 LiveEditionSettings settings, TimingState timingState, int teamsCount
});


$LiveEditionSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class _$LiveEditionCopyWithImpl<$Res>
    implements $LiveEditionCopyWith<$Res> {
  _$LiveEditionCopyWithImpl(this._self, this._then);

  final LiveEdition _self;
  final $Res Function(LiveEdition) _then;

/// Create a copy of LiveEdition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? settings = null,Object? timingState = null,Object? teamsCount = null,}) {
  return _then(_self.copyWith(
settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as LiveEditionSettings,timingState: null == timingState ? _self.timingState : timingState // ignore: cast_nullable_to_non_nullable
as TimingState,teamsCount: null == teamsCount ? _self.teamsCount : teamsCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of LiveEdition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LiveEditionSettingsCopyWith<$Res> get settings {
  
  return $LiveEditionSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}


/// Adds pattern-matching-related methods to [LiveEdition].
extension LiveEditionPatterns on LiveEdition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LiveEdition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LiveEdition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LiveEdition value)  $default,){
final _that = this;
switch (_that) {
case _LiveEdition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LiveEdition value)?  $default,){
final _that = this;
switch (_that) {
case _LiveEdition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LiveEditionSettings settings,  TimingState timingState,  int teamsCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LiveEdition() when $default != null:
return $default(_that.settings,_that.timingState,_that.teamsCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LiveEditionSettings settings,  TimingState timingState,  int teamsCount)  $default,) {final _that = this;
switch (_that) {
case _LiveEdition():
return $default(_that.settings,_that.timingState,_that.teamsCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LiveEditionSettings settings,  TimingState timingState,  int teamsCount)?  $default,) {final _that = this;
switch (_that) {
case _LiveEdition() when $default != null:
return $default(_that.settings,_that.timingState,_that.teamsCount);case _:
  return null;

}
}

}

/// @nodoc


class _LiveEdition implements LiveEdition {
  const _LiveEdition({required this.settings, required this.timingState, required this.teamsCount});
  

@override final  LiveEditionSettings settings;
@override final  TimingState timingState;
/// Number of teams in the ranking of the timing system, 0 when it is not read.
@override final  int teamsCount;

/// Create a copy of LiveEdition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LiveEditionCopyWith<_LiveEdition> get copyWith => __$LiveEditionCopyWithImpl<_LiveEdition>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LiveEdition&&(identical(other.settings, settings) || other.settings == settings)&&(identical(other.timingState, timingState) || other.timingState == timingState)&&(identical(other.teamsCount, teamsCount) || other.teamsCount == teamsCount));
}


@override
int get hashCode => Object.hash(runtimeType,settings,timingState,teamsCount);

@override
String toString() {
  return 'LiveEdition(settings: $settings, timingState: $timingState, teamsCount: $teamsCount)';
}


}

/// @nodoc
abstract mixin class _$LiveEditionCopyWith<$Res> implements $LiveEditionCopyWith<$Res> {
  factory _$LiveEditionCopyWith(_LiveEdition value, $Res Function(_LiveEdition) _then) = __$LiveEditionCopyWithImpl;
@override @useResult
$Res call({
 LiveEditionSettings settings, TimingState timingState, int teamsCount
});


@override $LiveEditionSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class __$LiveEditionCopyWithImpl<$Res>
    implements _$LiveEditionCopyWith<$Res> {
  __$LiveEditionCopyWithImpl(this._self, this._then);

  final _LiveEdition _self;
  final $Res Function(_LiveEdition) _then;

/// Create a copy of LiveEdition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? settings = null,Object? timingState = null,Object? teamsCount = null,}) {
  return _then(_LiveEdition(
settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as LiveEditionSettings,timingState: null == timingState ? _self.timingState : timingState // ignore: cast_nullable_to_non_nullable
as TimingState,teamsCount: null == teamsCount ? _self.teamsCount : teamsCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of LiveEdition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LiveEditionSettingsCopyWith<$Res> get settings {
  
  return $LiveEditionSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

/// @nodoc
mixin _$RaceresultLists {

 String get eventName;/// First day of the event, null when RaceResult does not give it.
 DateTime? get raceDate; String get rankingUrl; String get lapsUrl;
/// Create a copy of RaceresultLists
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RaceresultListsCopyWith<RaceresultLists> get copyWith => _$RaceresultListsCopyWithImpl<RaceresultLists>(this as RaceresultLists, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RaceresultLists&&(identical(other.eventName, eventName) || other.eventName == eventName)&&(identical(other.raceDate, raceDate) || other.raceDate == raceDate)&&(identical(other.rankingUrl, rankingUrl) || other.rankingUrl == rankingUrl)&&(identical(other.lapsUrl, lapsUrl) || other.lapsUrl == lapsUrl));
}


@override
int get hashCode => Object.hash(runtimeType,eventName,raceDate,rankingUrl,lapsUrl);

@override
String toString() {
  return 'RaceresultLists(eventName: $eventName, raceDate: $raceDate, rankingUrl: $rankingUrl, lapsUrl: $lapsUrl)';
}


}

/// @nodoc
abstract mixin class $RaceresultListsCopyWith<$Res>  {
  factory $RaceresultListsCopyWith(RaceresultLists value, $Res Function(RaceresultLists) _then) = _$RaceresultListsCopyWithImpl;
@useResult
$Res call({
 String eventName, DateTime? raceDate, String rankingUrl, String lapsUrl
});




}
/// @nodoc
class _$RaceresultListsCopyWithImpl<$Res>
    implements $RaceresultListsCopyWith<$Res> {
  _$RaceresultListsCopyWithImpl(this._self, this._then);

  final RaceresultLists _self;
  final $Res Function(RaceresultLists) _then;

/// Create a copy of RaceresultLists
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventName = null,Object? raceDate = freezed,Object? rankingUrl = null,Object? lapsUrl = null,}) {
  return _then(_self.copyWith(
eventName: null == eventName ? _self.eventName : eventName // ignore: cast_nullable_to_non_nullable
as String,raceDate: freezed == raceDate ? _self.raceDate : raceDate // ignore: cast_nullable_to_non_nullable
as DateTime?,rankingUrl: null == rankingUrl ? _self.rankingUrl : rankingUrl // ignore: cast_nullable_to_non_nullable
as String,lapsUrl: null == lapsUrl ? _self.lapsUrl : lapsUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RaceresultLists].
extension RaceresultListsPatterns on RaceresultLists {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RaceresultLists value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RaceresultLists() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RaceresultLists value)  $default,){
final _that = this;
switch (_that) {
case _RaceresultLists():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RaceresultLists value)?  $default,){
final _that = this;
switch (_that) {
case _RaceresultLists() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String eventName,  DateTime? raceDate,  String rankingUrl,  String lapsUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RaceresultLists() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String eventName,  DateTime? raceDate,  String rankingUrl,  String lapsUrl)  $default,) {final _that = this;
switch (_that) {
case _RaceresultLists():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String eventName,  DateTime? raceDate,  String rankingUrl,  String lapsUrl)?  $default,) {final _that = this;
switch (_that) {
case _RaceresultLists() when $default != null:
return $default(_that.eventName,_that.raceDate,_that.rankingUrl,_that.lapsUrl);case _:
  return null;

}
}

}

/// @nodoc


class _RaceresultLists implements RaceresultLists {
  const _RaceresultLists({required this.eventName, required this.raceDate, required this.rankingUrl, required this.lapsUrl});
  

@override final  String eventName;
/// First day of the event, null when RaceResult does not give it.
@override final  DateTime? raceDate;
@override final  String rankingUrl;
@override final  String lapsUrl;

/// Create a copy of RaceresultLists
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RaceresultListsCopyWith<_RaceresultLists> get copyWith => __$RaceresultListsCopyWithImpl<_RaceresultLists>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RaceresultLists&&(identical(other.eventName, eventName) || other.eventName == eventName)&&(identical(other.raceDate, raceDate) || other.raceDate == raceDate)&&(identical(other.rankingUrl, rankingUrl) || other.rankingUrl == rankingUrl)&&(identical(other.lapsUrl, lapsUrl) || other.lapsUrl == lapsUrl));
}


@override
int get hashCode => Object.hash(runtimeType,eventName,raceDate,rankingUrl,lapsUrl);

@override
String toString() {
  return 'RaceresultLists(eventName: $eventName, raceDate: $raceDate, rankingUrl: $rankingUrl, lapsUrl: $lapsUrl)';
}


}

/// @nodoc
abstract mixin class _$RaceresultListsCopyWith<$Res> implements $RaceresultListsCopyWith<$Res> {
  factory _$RaceresultListsCopyWith(_RaceresultLists value, $Res Function(_RaceresultLists) _then) = __$RaceresultListsCopyWithImpl;
@override @useResult
$Res call({
 String eventName, DateTime? raceDate, String rankingUrl, String lapsUrl
});




}
/// @nodoc
class __$RaceresultListsCopyWithImpl<$Res>
    implements _$RaceresultListsCopyWith<$Res> {
  __$RaceresultListsCopyWithImpl(this._self, this._then);

  final _RaceresultLists _self;
  final $Res Function(_RaceresultLists) _then;

/// Create a copy of RaceresultLists
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventName = null,Object? raceDate = freezed,Object? rankingUrl = null,Object? lapsUrl = null,}) {
  return _then(_RaceresultLists(
eventName: null == eventName ? _self.eventName : eventName // ignore: cast_nullable_to_non_nullable
as String,raceDate: freezed == raceDate ? _self.raceDate : raceDate // ignore: cast_nullable_to_non_nullable
as DateTime?,rankingUrl: null == rankingUrl ? _self.rankingUrl : rankingUrl // ignore: cast_nullable_to_non_nullable
as String,lapsUrl: null == lapsUrl ? _self.lapsUrl : lapsUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
