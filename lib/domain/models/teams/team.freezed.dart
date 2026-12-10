// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'team.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Team {

 String get dossard; String get pidTeam;/// Race the team takes part in. Each race has its own ranking.
 String get race;/// Rank in the race, null while the team is not ranked.
 int? get generalRank; String get teamName;/// ISO 3166-1 alpha-2 country code, null when unknown.
 String? get nationalityCode; String get category;/// Rank in the category, null while the team is not ranked.
 int? get categoryRank; int get lapsCount; double get distanceKm; double get averageSpeedKmh;/// Race time at the last passage of the team.
 Duration get totalTime;/// Moment the team last crossed the line: the lap in progress started then.
 DateTime? get lastPassageAt; Duration? get lastLapTime; Duration? get bestLapTime;
/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamCopyWith<Team> get copyWith => _$TeamCopyWithImpl<Team>(this as Team, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Team&&(identical(other.dossard, dossard) || other.dossard == dossard)&&(identical(other.pidTeam, pidTeam) || other.pidTeam == pidTeam)&&(identical(other.race, race) || other.race == race)&&(identical(other.generalRank, generalRank) || other.generalRank == generalRank)&&(identical(other.teamName, teamName) || other.teamName == teamName)&&(identical(other.nationalityCode, nationalityCode) || other.nationalityCode == nationalityCode)&&(identical(other.category, category) || other.category == category)&&(identical(other.categoryRank, categoryRank) || other.categoryRank == categoryRank)&&(identical(other.lapsCount, lapsCount) || other.lapsCount == lapsCount)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.averageSpeedKmh, averageSpeedKmh) || other.averageSpeedKmh == averageSpeedKmh)&&(identical(other.totalTime, totalTime) || other.totalTime == totalTime)&&(identical(other.lastPassageAt, lastPassageAt) || other.lastPassageAt == lastPassageAt)&&(identical(other.lastLapTime, lastLapTime) || other.lastLapTime == lastLapTime)&&(identical(other.bestLapTime, bestLapTime) || other.bestLapTime == bestLapTime));
}


@override
int get hashCode => Object.hash(runtimeType,dossard,pidTeam,race,generalRank,teamName,nationalityCode,category,categoryRank,lapsCount,distanceKm,averageSpeedKmh,totalTime,lastPassageAt,lastLapTime,bestLapTime);

@override
String toString() {
  return 'Team(dossard: $dossard, pidTeam: $pidTeam, race: $race, generalRank: $generalRank, teamName: $teamName, nationalityCode: $nationalityCode, category: $category, categoryRank: $categoryRank, lapsCount: $lapsCount, distanceKm: $distanceKm, averageSpeedKmh: $averageSpeedKmh, totalTime: $totalTime, lastPassageAt: $lastPassageAt, lastLapTime: $lastLapTime, bestLapTime: $bestLapTime)';
}


}

/// @nodoc
abstract mixin class $TeamCopyWith<$Res>  {
  factory $TeamCopyWith(Team value, $Res Function(Team) _then) = _$TeamCopyWithImpl;
@useResult
$Res call({
 String dossard, String pidTeam, String race, int? generalRank, String teamName, String? nationalityCode, String category, int? categoryRank, int lapsCount, double distanceKm, double averageSpeedKmh, Duration totalTime, DateTime? lastPassageAt, Duration? lastLapTime, Duration? bestLapTime
});




}
/// @nodoc
class _$TeamCopyWithImpl<$Res>
    implements $TeamCopyWith<$Res> {
  _$TeamCopyWithImpl(this._self, this._then);

  final Team _self;
  final $Res Function(Team) _then;

/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dossard = null,Object? pidTeam = null,Object? race = null,Object? generalRank = freezed,Object? teamName = null,Object? nationalityCode = freezed,Object? category = null,Object? categoryRank = freezed,Object? lapsCount = null,Object? distanceKm = null,Object? averageSpeedKmh = null,Object? totalTime = null,Object? lastPassageAt = freezed,Object? lastLapTime = freezed,Object? bestLapTime = freezed,}) {
  return _then(_self.copyWith(
dossard: null == dossard ? _self.dossard : dossard // ignore: cast_nullable_to_non_nullable
as String,pidTeam: null == pidTeam ? _self.pidTeam : pidTeam // ignore: cast_nullable_to_non_nullable
as String,race: null == race ? _self.race : race // ignore: cast_nullable_to_non_nullable
as String,generalRank: freezed == generalRank ? _self.generalRank : generalRank // ignore: cast_nullable_to_non_nullable
as int?,teamName: null == teamName ? _self.teamName : teamName // ignore: cast_nullable_to_non_nullable
as String,nationalityCode: freezed == nationalityCode ? _self.nationalityCode : nationalityCode // ignore: cast_nullable_to_non_nullable
as String?,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,categoryRank: freezed == categoryRank ? _self.categoryRank : categoryRank // ignore: cast_nullable_to_non_nullable
as int?,lapsCount: null == lapsCount ? _self.lapsCount : lapsCount // ignore: cast_nullable_to_non_nullable
as int,distanceKm: null == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double,averageSpeedKmh: null == averageSpeedKmh ? _self.averageSpeedKmh : averageSpeedKmh // ignore: cast_nullable_to_non_nullable
as double,totalTime: null == totalTime ? _self.totalTime : totalTime // ignore: cast_nullable_to_non_nullable
as Duration,lastPassageAt: freezed == lastPassageAt ? _self.lastPassageAt : lastPassageAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastLapTime: freezed == lastLapTime ? _self.lastLapTime : lastLapTime // ignore: cast_nullable_to_non_nullable
as Duration?,bestLapTime: freezed == bestLapTime ? _self.bestLapTime : bestLapTime // ignore: cast_nullable_to_non_nullable
as Duration?,
  ));
}

}


/// Adds pattern-matching-related methods to [Team].
extension TeamPatterns on Team {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Team value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Team() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Team value)  $default,){
final _that = this;
switch (_that) {
case _Team():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Team value)?  $default,){
final _that = this;
switch (_that) {
case _Team() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String dossard,  String pidTeam,  String race,  int? generalRank,  String teamName,  String? nationalityCode,  String category,  int? categoryRank,  int lapsCount,  double distanceKm,  double averageSpeedKmh,  Duration totalTime,  DateTime? lastPassageAt,  Duration? lastLapTime,  Duration? bestLapTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Team() when $default != null:
return $default(_that.dossard,_that.pidTeam,_that.race,_that.generalRank,_that.teamName,_that.nationalityCode,_that.category,_that.categoryRank,_that.lapsCount,_that.distanceKm,_that.averageSpeedKmh,_that.totalTime,_that.lastPassageAt,_that.lastLapTime,_that.bestLapTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String dossard,  String pidTeam,  String race,  int? generalRank,  String teamName,  String? nationalityCode,  String category,  int? categoryRank,  int lapsCount,  double distanceKm,  double averageSpeedKmh,  Duration totalTime,  DateTime? lastPassageAt,  Duration? lastLapTime,  Duration? bestLapTime)  $default,) {final _that = this;
switch (_that) {
case _Team():
return $default(_that.dossard,_that.pidTeam,_that.race,_that.generalRank,_that.teamName,_that.nationalityCode,_that.category,_that.categoryRank,_that.lapsCount,_that.distanceKm,_that.averageSpeedKmh,_that.totalTime,_that.lastPassageAt,_that.lastLapTime,_that.bestLapTime);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String dossard,  String pidTeam,  String race,  int? generalRank,  String teamName,  String? nationalityCode,  String category,  int? categoryRank,  int lapsCount,  double distanceKm,  double averageSpeedKmh,  Duration totalTime,  DateTime? lastPassageAt,  Duration? lastLapTime,  Duration? bestLapTime)?  $default,) {final _that = this;
switch (_that) {
case _Team() when $default != null:
return $default(_that.dossard,_that.pidTeam,_that.race,_that.generalRank,_that.teamName,_that.nationalityCode,_that.category,_that.categoryRank,_that.lapsCount,_that.distanceKm,_that.averageSpeedKmh,_that.totalTime,_that.lastPassageAt,_that.lastLapTime,_that.bestLapTime);case _:
  return null;

}
}

}

/// @nodoc


class _Team implements Team {
  const _Team({required this.dossard, required this.pidTeam, required this.race, required this.generalRank, required this.teamName, required this.nationalityCode, required this.category, required this.categoryRank, required this.lapsCount, required this.distanceKm, required this.averageSpeedKmh, required this.totalTime, required this.lastPassageAt, required this.lastLapTime, required this.bestLapTime});
  

@override final  String dossard;
@override final  String pidTeam;
/// Race the team takes part in. Each race has its own ranking.
@override final  String race;
/// Rank in the race, null while the team is not ranked.
@override final  int? generalRank;
@override final  String teamName;
/// ISO 3166-1 alpha-2 country code, null when unknown.
@override final  String? nationalityCode;
@override final  String category;
/// Rank in the category, null while the team is not ranked.
@override final  int? categoryRank;
@override final  int lapsCount;
@override final  double distanceKm;
@override final  double averageSpeedKmh;
/// Race time at the last passage of the team.
@override final  Duration totalTime;
/// Moment the team last crossed the line: the lap in progress started then.
@override final  DateTime? lastPassageAt;
@override final  Duration? lastLapTime;
@override final  Duration? bestLapTime;

/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeamCopyWith<_Team> get copyWith => __$TeamCopyWithImpl<_Team>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Team&&(identical(other.dossard, dossard) || other.dossard == dossard)&&(identical(other.pidTeam, pidTeam) || other.pidTeam == pidTeam)&&(identical(other.race, race) || other.race == race)&&(identical(other.generalRank, generalRank) || other.generalRank == generalRank)&&(identical(other.teamName, teamName) || other.teamName == teamName)&&(identical(other.nationalityCode, nationalityCode) || other.nationalityCode == nationalityCode)&&(identical(other.category, category) || other.category == category)&&(identical(other.categoryRank, categoryRank) || other.categoryRank == categoryRank)&&(identical(other.lapsCount, lapsCount) || other.lapsCount == lapsCount)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.averageSpeedKmh, averageSpeedKmh) || other.averageSpeedKmh == averageSpeedKmh)&&(identical(other.totalTime, totalTime) || other.totalTime == totalTime)&&(identical(other.lastPassageAt, lastPassageAt) || other.lastPassageAt == lastPassageAt)&&(identical(other.lastLapTime, lastLapTime) || other.lastLapTime == lastLapTime)&&(identical(other.bestLapTime, bestLapTime) || other.bestLapTime == bestLapTime));
}


@override
int get hashCode => Object.hash(runtimeType,dossard,pidTeam,race,generalRank,teamName,nationalityCode,category,categoryRank,lapsCount,distanceKm,averageSpeedKmh,totalTime,lastPassageAt,lastLapTime,bestLapTime);

@override
String toString() {
  return 'Team(dossard: $dossard, pidTeam: $pidTeam, race: $race, generalRank: $generalRank, teamName: $teamName, nationalityCode: $nationalityCode, category: $category, categoryRank: $categoryRank, lapsCount: $lapsCount, distanceKm: $distanceKm, averageSpeedKmh: $averageSpeedKmh, totalTime: $totalTime, lastPassageAt: $lastPassageAt, lastLapTime: $lastLapTime, bestLapTime: $bestLapTime)';
}


}

/// @nodoc
abstract mixin class _$TeamCopyWith<$Res> implements $TeamCopyWith<$Res> {
  factory _$TeamCopyWith(_Team value, $Res Function(_Team) _then) = __$TeamCopyWithImpl;
@override @useResult
$Res call({
 String dossard, String pidTeam, String race, int? generalRank, String teamName, String? nationalityCode, String category, int? categoryRank, int lapsCount, double distanceKm, double averageSpeedKmh, Duration totalTime, DateTime? lastPassageAt, Duration? lastLapTime, Duration? bestLapTime
});




}
/// @nodoc
class __$TeamCopyWithImpl<$Res>
    implements _$TeamCopyWith<$Res> {
  __$TeamCopyWithImpl(this._self, this._then);

  final _Team _self;
  final $Res Function(_Team) _then;

/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dossard = null,Object? pidTeam = null,Object? race = null,Object? generalRank = freezed,Object? teamName = null,Object? nationalityCode = freezed,Object? category = null,Object? categoryRank = freezed,Object? lapsCount = null,Object? distanceKm = null,Object? averageSpeedKmh = null,Object? totalTime = null,Object? lastPassageAt = freezed,Object? lastLapTime = freezed,Object? bestLapTime = freezed,}) {
  return _then(_Team(
dossard: null == dossard ? _self.dossard : dossard // ignore: cast_nullable_to_non_nullable
as String,pidTeam: null == pidTeam ? _self.pidTeam : pidTeam // ignore: cast_nullable_to_non_nullable
as String,race: null == race ? _self.race : race // ignore: cast_nullable_to_non_nullable
as String,generalRank: freezed == generalRank ? _self.generalRank : generalRank // ignore: cast_nullable_to_non_nullable
as int?,teamName: null == teamName ? _self.teamName : teamName // ignore: cast_nullable_to_non_nullable
as String,nationalityCode: freezed == nationalityCode ? _self.nationalityCode : nationalityCode // ignore: cast_nullable_to_non_nullable
as String?,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,categoryRank: freezed == categoryRank ? _self.categoryRank : categoryRank // ignore: cast_nullable_to_non_nullable
as int?,lapsCount: null == lapsCount ? _self.lapsCount : lapsCount // ignore: cast_nullable_to_non_nullable
as int,distanceKm: null == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double,averageSpeedKmh: null == averageSpeedKmh ? _self.averageSpeedKmh : averageSpeedKmh // ignore: cast_nullable_to_non_nullable
as double,totalTime: null == totalTime ? _self.totalTime : totalTime // ignore: cast_nullable_to_non_nullable
as Duration,lastPassageAt: freezed == lastPassageAt ? _self.lastPassageAt : lastPassageAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastLapTime: freezed == lastLapTime ? _self.lastLapTime : lastLapTime // ignore: cast_nullable_to_non_nullable
as Duration?,bestLapTime: freezed == bestLapTime ? _self.bestLapTime : bestLapTime // ignore: cast_nullable_to_non_nullable
as Duration?,
  ));
}


}

// dart format on
