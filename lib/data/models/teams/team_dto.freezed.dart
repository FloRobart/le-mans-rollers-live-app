// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'team_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TeamDto {

 String get dossard; String get pidTeam; String get race; int? get generalRank; String get teamName; String? get nationalityCode; String get category; int? get categoryRank; int get lapsCount; double get distanceKm; double get averageSpeedKmh; int get totalTimeMs; String? get lastPassageAt; int? get lastLapTimeMs; int? get bestLapTimeMs;
/// Create a copy of TeamDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamDtoCopyWith<TeamDto> get copyWith => _$TeamDtoCopyWithImpl<TeamDto>(this as TeamDto, _$identity);

  /// Serializes this TeamDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamDto&&(identical(other.dossard, dossard) || other.dossard == dossard)&&(identical(other.pidTeam, pidTeam) || other.pidTeam == pidTeam)&&(identical(other.race, race) || other.race == race)&&(identical(other.generalRank, generalRank) || other.generalRank == generalRank)&&(identical(other.teamName, teamName) || other.teamName == teamName)&&(identical(other.nationalityCode, nationalityCode) || other.nationalityCode == nationalityCode)&&(identical(other.category, category) || other.category == category)&&(identical(other.categoryRank, categoryRank) || other.categoryRank == categoryRank)&&(identical(other.lapsCount, lapsCount) || other.lapsCount == lapsCount)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.averageSpeedKmh, averageSpeedKmh) || other.averageSpeedKmh == averageSpeedKmh)&&(identical(other.totalTimeMs, totalTimeMs) || other.totalTimeMs == totalTimeMs)&&(identical(other.lastPassageAt, lastPassageAt) || other.lastPassageAt == lastPassageAt)&&(identical(other.lastLapTimeMs, lastLapTimeMs) || other.lastLapTimeMs == lastLapTimeMs)&&(identical(other.bestLapTimeMs, bestLapTimeMs) || other.bestLapTimeMs == bestLapTimeMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dossard,pidTeam,race,generalRank,teamName,nationalityCode,category,categoryRank,lapsCount,distanceKm,averageSpeedKmh,totalTimeMs,lastPassageAt,lastLapTimeMs,bestLapTimeMs);

@override
String toString() {
  return 'TeamDto(dossard: $dossard, pidTeam: $pidTeam, race: $race, generalRank: $generalRank, teamName: $teamName, nationalityCode: $nationalityCode, category: $category, categoryRank: $categoryRank, lapsCount: $lapsCount, distanceKm: $distanceKm, averageSpeedKmh: $averageSpeedKmh, totalTimeMs: $totalTimeMs, lastPassageAt: $lastPassageAt, lastLapTimeMs: $lastLapTimeMs, bestLapTimeMs: $bestLapTimeMs)';
}


}

/// @nodoc
abstract mixin class $TeamDtoCopyWith<$Res>  {
  factory $TeamDtoCopyWith(TeamDto value, $Res Function(TeamDto) _then) = _$TeamDtoCopyWithImpl;
@useResult
$Res call({
 String dossard, String pidTeam, String race, int? generalRank, String teamName, String? nationalityCode, String category, int? categoryRank, int lapsCount, double distanceKm, double averageSpeedKmh, int totalTimeMs, String? lastPassageAt, int? lastLapTimeMs, int? bestLapTimeMs
});




}
/// @nodoc
class _$TeamDtoCopyWithImpl<$Res>
    implements $TeamDtoCopyWith<$Res> {
  _$TeamDtoCopyWithImpl(this._self, this._then);

  final TeamDto _self;
  final $Res Function(TeamDto) _then;

/// Create a copy of TeamDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dossard = null,Object? pidTeam = null,Object? race = null,Object? generalRank = freezed,Object? teamName = null,Object? nationalityCode = freezed,Object? category = null,Object? categoryRank = freezed,Object? lapsCount = null,Object? distanceKm = null,Object? averageSpeedKmh = null,Object? totalTimeMs = null,Object? lastPassageAt = freezed,Object? lastLapTimeMs = freezed,Object? bestLapTimeMs = freezed,}) {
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
as double,totalTimeMs: null == totalTimeMs ? _self.totalTimeMs : totalTimeMs // ignore: cast_nullable_to_non_nullable
as int,lastPassageAt: freezed == lastPassageAt ? _self.lastPassageAt : lastPassageAt // ignore: cast_nullable_to_non_nullable
as String?,lastLapTimeMs: freezed == lastLapTimeMs ? _self.lastLapTimeMs : lastLapTimeMs // ignore: cast_nullable_to_non_nullable
as int?,bestLapTimeMs: freezed == bestLapTimeMs ? _self.bestLapTimeMs : bestLapTimeMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [TeamDto].
extension TeamDtoPatterns on TeamDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeamDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeamDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeamDto value)  $default,){
final _that = this;
switch (_that) {
case _TeamDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeamDto value)?  $default,){
final _that = this;
switch (_that) {
case _TeamDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String dossard,  String pidTeam,  String race,  int? generalRank,  String teamName,  String? nationalityCode,  String category,  int? categoryRank,  int lapsCount,  double distanceKm,  double averageSpeedKmh,  int totalTimeMs,  String? lastPassageAt,  int? lastLapTimeMs,  int? bestLapTimeMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeamDto() when $default != null:
return $default(_that.dossard,_that.pidTeam,_that.race,_that.generalRank,_that.teamName,_that.nationalityCode,_that.category,_that.categoryRank,_that.lapsCount,_that.distanceKm,_that.averageSpeedKmh,_that.totalTimeMs,_that.lastPassageAt,_that.lastLapTimeMs,_that.bestLapTimeMs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String dossard,  String pidTeam,  String race,  int? generalRank,  String teamName,  String? nationalityCode,  String category,  int? categoryRank,  int lapsCount,  double distanceKm,  double averageSpeedKmh,  int totalTimeMs,  String? lastPassageAt,  int? lastLapTimeMs,  int? bestLapTimeMs)  $default,) {final _that = this;
switch (_that) {
case _TeamDto():
return $default(_that.dossard,_that.pidTeam,_that.race,_that.generalRank,_that.teamName,_that.nationalityCode,_that.category,_that.categoryRank,_that.lapsCount,_that.distanceKm,_that.averageSpeedKmh,_that.totalTimeMs,_that.lastPassageAt,_that.lastLapTimeMs,_that.bestLapTimeMs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String dossard,  String pidTeam,  String race,  int? generalRank,  String teamName,  String? nationalityCode,  String category,  int? categoryRank,  int lapsCount,  double distanceKm,  double averageSpeedKmh,  int totalTimeMs,  String? lastPassageAt,  int? lastLapTimeMs,  int? bestLapTimeMs)?  $default,) {final _that = this;
switch (_that) {
case _TeamDto() when $default != null:
return $default(_that.dossard,_that.pidTeam,_that.race,_that.generalRank,_that.teamName,_that.nationalityCode,_that.category,_that.categoryRank,_that.lapsCount,_that.distanceKm,_that.averageSpeedKmh,_that.totalTimeMs,_that.lastPassageAt,_that.lastLapTimeMs,_that.bestLapTimeMs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TeamDto implements TeamDto {
  const _TeamDto({required this.dossard, required this.pidTeam, required this.race, required this.generalRank, required this.teamName, required this.nationalityCode, required this.category, required this.categoryRank, required this.lapsCount, required this.distanceKm, required this.averageSpeedKmh, required this.totalTimeMs, required this.lastPassageAt, required this.lastLapTimeMs, required this.bestLapTimeMs});
  factory _TeamDto.fromJson(Map<String, dynamic> json) => _$TeamDtoFromJson(json);

@override final  String dossard;
@override final  String pidTeam;
@override final  String race;
@override final  int? generalRank;
@override final  String teamName;
@override final  String? nationalityCode;
@override final  String category;
@override final  int? categoryRank;
@override final  int lapsCount;
@override final  double distanceKm;
@override final  double averageSpeedKmh;
@override final  int totalTimeMs;
@override final  String? lastPassageAt;
@override final  int? lastLapTimeMs;
@override final  int? bestLapTimeMs;

/// Create a copy of TeamDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeamDtoCopyWith<_TeamDto> get copyWith => __$TeamDtoCopyWithImpl<_TeamDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeamDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeamDto&&(identical(other.dossard, dossard) || other.dossard == dossard)&&(identical(other.pidTeam, pidTeam) || other.pidTeam == pidTeam)&&(identical(other.race, race) || other.race == race)&&(identical(other.generalRank, generalRank) || other.generalRank == generalRank)&&(identical(other.teamName, teamName) || other.teamName == teamName)&&(identical(other.nationalityCode, nationalityCode) || other.nationalityCode == nationalityCode)&&(identical(other.category, category) || other.category == category)&&(identical(other.categoryRank, categoryRank) || other.categoryRank == categoryRank)&&(identical(other.lapsCount, lapsCount) || other.lapsCount == lapsCount)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.averageSpeedKmh, averageSpeedKmh) || other.averageSpeedKmh == averageSpeedKmh)&&(identical(other.totalTimeMs, totalTimeMs) || other.totalTimeMs == totalTimeMs)&&(identical(other.lastPassageAt, lastPassageAt) || other.lastPassageAt == lastPassageAt)&&(identical(other.lastLapTimeMs, lastLapTimeMs) || other.lastLapTimeMs == lastLapTimeMs)&&(identical(other.bestLapTimeMs, bestLapTimeMs) || other.bestLapTimeMs == bestLapTimeMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dossard,pidTeam,race,generalRank,teamName,nationalityCode,category,categoryRank,lapsCount,distanceKm,averageSpeedKmh,totalTimeMs,lastPassageAt,lastLapTimeMs,bestLapTimeMs);

@override
String toString() {
  return 'TeamDto(dossard: $dossard, pidTeam: $pidTeam, race: $race, generalRank: $generalRank, teamName: $teamName, nationalityCode: $nationalityCode, category: $category, categoryRank: $categoryRank, lapsCount: $lapsCount, distanceKm: $distanceKm, averageSpeedKmh: $averageSpeedKmh, totalTimeMs: $totalTimeMs, lastPassageAt: $lastPassageAt, lastLapTimeMs: $lastLapTimeMs, bestLapTimeMs: $bestLapTimeMs)';
}


}

/// @nodoc
abstract mixin class _$TeamDtoCopyWith<$Res> implements $TeamDtoCopyWith<$Res> {
  factory _$TeamDtoCopyWith(_TeamDto value, $Res Function(_TeamDto) _then) = __$TeamDtoCopyWithImpl;
@override @useResult
$Res call({
 String dossard, String pidTeam, String race, int? generalRank, String teamName, String? nationalityCode, String category, int? categoryRank, int lapsCount, double distanceKm, double averageSpeedKmh, int totalTimeMs, String? lastPassageAt, int? lastLapTimeMs, int? bestLapTimeMs
});




}
/// @nodoc
class __$TeamDtoCopyWithImpl<$Res>
    implements _$TeamDtoCopyWith<$Res> {
  __$TeamDtoCopyWithImpl(this._self, this._then);

  final _TeamDto _self;
  final $Res Function(_TeamDto) _then;

/// Create a copy of TeamDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dossard = null,Object? pidTeam = null,Object? race = null,Object? generalRank = freezed,Object? teamName = null,Object? nationalityCode = freezed,Object? category = null,Object? categoryRank = freezed,Object? lapsCount = null,Object? distanceKm = null,Object? averageSpeedKmh = null,Object? totalTimeMs = null,Object? lastPassageAt = freezed,Object? lastLapTimeMs = freezed,Object? bestLapTimeMs = freezed,}) {
  return _then(_TeamDto(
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
as double,totalTimeMs: null == totalTimeMs ? _self.totalTimeMs : totalTimeMs // ignore: cast_nullable_to_non_nullable
as int,lastPassageAt: freezed == lastPassageAt ? _self.lastPassageAt : lastPassageAt // ignore: cast_nullable_to_non_nullable
as String?,lastLapTimeMs: freezed == lastLapTimeMs ? _self.lastLapTimeMs : lastLapTimeMs // ignore: cast_nullable_to_non_nullable
as int?,bestLapTimeMs: freezed == bestLapTimeMs ? _self.bestLapTimeMs : bestLapTimeMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
