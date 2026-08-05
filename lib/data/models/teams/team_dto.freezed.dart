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

 String get dossard; String get pidTeam; int get generalRank; String get teamName; String get nationalityImage; int get lapsCount; double get distance; double get averageSpeed; String get totalTime; String get category; List<LapDto> get laps;
/// Create a copy of TeamDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamDtoCopyWith<TeamDto> get copyWith => _$TeamDtoCopyWithImpl<TeamDto>(this as TeamDto, _$identity);

  /// Serializes this TeamDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamDto&&(identical(other.dossard, dossard) || other.dossard == dossard)&&(identical(other.pidTeam, pidTeam) || other.pidTeam == pidTeam)&&(identical(other.generalRank, generalRank) || other.generalRank == generalRank)&&(identical(other.teamName, teamName) || other.teamName == teamName)&&(identical(other.nationalityImage, nationalityImage) || other.nationalityImage == nationalityImage)&&(identical(other.lapsCount, lapsCount) || other.lapsCount == lapsCount)&&(identical(other.distance, distance) || other.distance == distance)&&(identical(other.averageSpeed, averageSpeed) || other.averageSpeed == averageSpeed)&&(identical(other.totalTime, totalTime) || other.totalTime == totalTime)&&(identical(other.category, category) || other.category == category)&&const DeepCollectionEquality().equals(other.laps, laps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dossard,pidTeam,generalRank,teamName,nationalityImage,lapsCount,distance,averageSpeed,totalTime,category,const DeepCollectionEquality().hash(laps));

@override
String toString() {
  return 'TeamDto(dossard: $dossard, pidTeam: $pidTeam, generalRank: $generalRank, teamName: $teamName, nationalityImage: $nationalityImage, lapsCount: $lapsCount, distance: $distance, averageSpeed: $averageSpeed, totalTime: $totalTime, category: $category, laps: $laps)';
}


}

/// @nodoc
abstract mixin class $TeamDtoCopyWith<$Res>  {
  factory $TeamDtoCopyWith(TeamDto value, $Res Function(TeamDto) _then) = _$TeamDtoCopyWithImpl;
@useResult
$Res call({
 String dossard, String pidTeam, int generalRank, String teamName, String nationalityImage, int lapsCount, double distance, double averageSpeed, String totalTime, String category, List<LapDto> laps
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
@pragma('vm:prefer-inline') @override $Res call({Object? dossard = null,Object? pidTeam = null,Object? generalRank = null,Object? teamName = null,Object? nationalityImage = null,Object? lapsCount = null,Object? distance = null,Object? averageSpeed = null,Object? totalTime = null,Object? category = null,Object? laps = null,}) {
  return _then(_self.copyWith(
dossard: null == dossard ? _self.dossard : dossard // ignore: cast_nullable_to_non_nullable
as String,pidTeam: null == pidTeam ? _self.pidTeam : pidTeam // ignore: cast_nullable_to_non_nullable
as String,generalRank: null == generalRank ? _self.generalRank : generalRank // ignore: cast_nullable_to_non_nullable
as int,teamName: null == teamName ? _self.teamName : teamName // ignore: cast_nullable_to_non_nullable
as String,nationalityImage: null == nationalityImage ? _self.nationalityImage : nationalityImage // ignore: cast_nullable_to_non_nullable
as String,lapsCount: null == lapsCount ? _self.lapsCount : lapsCount // ignore: cast_nullable_to_non_nullable
as int,distance: null == distance ? _self.distance : distance // ignore: cast_nullable_to_non_nullable
as double,averageSpeed: null == averageSpeed ? _self.averageSpeed : averageSpeed // ignore: cast_nullable_to_non_nullable
as double,totalTime: null == totalTime ? _self.totalTime : totalTime // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,laps: null == laps ? _self.laps : laps // ignore: cast_nullable_to_non_nullable
as List<LapDto>,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String dossard,  String pidTeam,  int generalRank,  String teamName,  String nationalityImage,  int lapsCount,  double distance,  double averageSpeed,  String totalTime,  String category,  List<LapDto> laps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeamDto() when $default != null:
return $default(_that.dossard,_that.pidTeam,_that.generalRank,_that.teamName,_that.nationalityImage,_that.lapsCount,_that.distance,_that.averageSpeed,_that.totalTime,_that.category,_that.laps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String dossard,  String pidTeam,  int generalRank,  String teamName,  String nationalityImage,  int lapsCount,  double distance,  double averageSpeed,  String totalTime,  String category,  List<LapDto> laps)  $default,) {final _that = this;
switch (_that) {
case _TeamDto():
return $default(_that.dossard,_that.pidTeam,_that.generalRank,_that.teamName,_that.nationalityImage,_that.lapsCount,_that.distance,_that.averageSpeed,_that.totalTime,_that.category,_that.laps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String dossard,  String pidTeam,  int generalRank,  String teamName,  String nationalityImage,  int lapsCount,  double distance,  double averageSpeed,  String totalTime,  String category,  List<LapDto> laps)?  $default,) {final _that = this;
switch (_that) {
case _TeamDto() when $default != null:
return $default(_that.dossard,_that.pidTeam,_that.generalRank,_that.teamName,_that.nationalityImage,_that.lapsCount,_that.distance,_that.averageSpeed,_that.totalTime,_that.category,_that.laps);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TeamDto implements TeamDto {
  const _TeamDto({required this.dossard, required this.pidTeam, required this.generalRank, required this.teamName, required this.nationalityImage, required this.lapsCount, required this.distance, required this.averageSpeed, required this.totalTime, required this.category, required final  List<LapDto> laps}): _laps = laps;
  factory _TeamDto.fromJson(Map<String, dynamic> json) => _$TeamDtoFromJson(json);

@override final  String dossard;
@override final  String pidTeam;
@override final  int generalRank;
@override final  String teamName;
@override final  String nationalityImage;
@override final  int lapsCount;
@override final  double distance;
@override final  double averageSpeed;
@override final  String totalTime;
@override final  String category;
 final  List<LapDto> _laps;
@override List<LapDto> get laps {
  if (_laps is EqualUnmodifiableListView) return _laps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_laps);
}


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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeamDto&&(identical(other.dossard, dossard) || other.dossard == dossard)&&(identical(other.pidTeam, pidTeam) || other.pidTeam == pidTeam)&&(identical(other.generalRank, generalRank) || other.generalRank == generalRank)&&(identical(other.teamName, teamName) || other.teamName == teamName)&&(identical(other.nationalityImage, nationalityImage) || other.nationalityImage == nationalityImage)&&(identical(other.lapsCount, lapsCount) || other.lapsCount == lapsCount)&&(identical(other.distance, distance) || other.distance == distance)&&(identical(other.averageSpeed, averageSpeed) || other.averageSpeed == averageSpeed)&&(identical(other.totalTime, totalTime) || other.totalTime == totalTime)&&(identical(other.category, category) || other.category == category)&&const DeepCollectionEquality().equals(other._laps, _laps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dossard,pidTeam,generalRank,teamName,nationalityImage,lapsCount,distance,averageSpeed,totalTime,category,const DeepCollectionEquality().hash(_laps));

@override
String toString() {
  return 'TeamDto(dossard: $dossard, pidTeam: $pidTeam, generalRank: $generalRank, teamName: $teamName, nationalityImage: $nationalityImage, lapsCount: $lapsCount, distance: $distance, averageSpeed: $averageSpeed, totalTime: $totalTime, category: $category, laps: $laps)';
}


}

/// @nodoc
abstract mixin class _$TeamDtoCopyWith<$Res> implements $TeamDtoCopyWith<$Res> {
  factory _$TeamDtoCopyWith(_TeamDto value, $Res Function(_TeamDto) _then) = __$TeamDtoCopyWithImpl;
@override @useResult
$Res call({
 String dossard, String pidTeam, int generalRank, String teamName, String nationalityImage, int lapsCount, double distance, double averageSpeed, String totalTime, String category, List<LapDto> laps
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
@override @pragma('vm:prefer-inline') $Res call({Object? dossard = null,Object? pidTeam = null,Object? generalRank = null,Object? teamName = null,Object? nationalityImage = null,Object? lapsCount = null,Object? distance = null,Object? averageSpeed = null,Object? totalTime = null,Object? category = null,Object? laps = null,}) {
  return _then(_TeamDto(
dossard: null == dossard ? _self.dossard : dossard // ignore: cast_nullable_to_non_nullable
as String,pidTeam: null == pidTeam ? _self.pidTeam : pidTeam // ignore: cast_nullable_to_non_nullable
as String,generalRank: null == generalRank ? _self.generalRank : generalRank // ignore: cast_nullable_to_non_nullable
as int,teamName: null == teamName ? _self.teamName : teamName // ignore: cast_nullable_to_non_nullable
as String,nationalityImage: null == nationalityImage ? _self.nationalityImage : nationalityImage // ignore: cast_nullable_to_non_nullable
as String,lapsCount: null == lapsCount ? _self.lapsCount : lapsCount // ignore: cast_nullable_to_non_nullable
as int,distance: null == distance ? _self.distance : distance // ignore: cast_nullable_to_non_nullable
as double,averageSpeed: null == averageSpeed ? _self.averageSpeed : averageSpeed // ignore: cast_nullable_to_non_nullable
as double,totalTime: null == totalTime ? _self.totalTime : totalTime // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,laps: null == laps ? _self._laps : laps // ignore: cast_nullable_to_non_nullable
as List<LapDto>,
  ));
}


}

// dart format on
