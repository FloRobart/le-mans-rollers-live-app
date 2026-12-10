// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'team_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TeamDetail {

 Team get team; List<Lap> get laps;
/// Create a copy of TeamDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamDetailCopyWith<TeamDetail> get copyWith => _$TeamDetailCopyWithImpl<TeamDetail>(this as TeamDetail, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamDetail&&(identical(other.team, team) || other.team == team)&&const DeepCollectionEquality().equals(other.laps, laps));
}


@override
int get hashCode => Object.hash(runtimeType,team,const DeepCollectionEquality().hash(laps));

@override
String toString() {
  return 'TeamDetail(team: $team, laps: $laps)';
}


}

/// @nodoc
abstract mixin class $TeamDetailCopyWith<$Res>  {
  factory $TeamDetailCopyWith(TeamDetail value, $Res Function(TeamDetail) _then) = _$TeamDetailCopyWithImpl;
@useResult
$Res call({
 Team team, List<Lap> laps
});


$TeamCopyWith<$Res> get team;

}
/// @nodoc
class _$TeamDetailCopyWithImpl<$Res>
    implements $TeamDetailCopyWith<$Res> {
  _$TeamDetailCopyWithImpl(this._self, this._then);

  final TeamDetail _self;
  final $Res Function(TeamDetail) _then;

/// Create a copy of TeamDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? team = null,Object? laps = null,}) {
  return _then(_self.copyWith(
team: null == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as Team,laps: null == laps ? _self.laps : laps // ignore: cast_nullable_to_non_nullable
as List<Lap>,
  ));
}
/// Create a copy of TeamDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamCopyWith<$Res> get team {
  
  return $TeamCopyWith<$Res>(_self.team, (value) {
    return _then(_self.copyWith(team: value));
  });
}
}


/// Adds pattern-matching-related methods to [TeamDetail].
extension TeamDetailPatterns on TeamDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeamDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeamDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeamDetail value)  $default,){
final _that = this;
switch (_that) {
case _TeamDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeamDetail value)?  $default,){
final _that = this;
switch (_that) {
case _TeamDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Team team,  List<Lap> laps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeamDetail() when $default != null:
return $default(_that.team,_that.laps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Team team,  List<Lap> laps)  $default,) {final _that = this;
switch (_that) {
case _TeamDetail():
return $default(_that.team,_that.laps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Team team,  List<Lap> laps)?  $default,) {final _that = this;
switch (_that) {
case _TeamDetail() when $default != null:
return $default(_that.team,_that.laps);case _:
  return null;

}
}

}

/// @nodoc


class _TeamDetail implements TeamDetail {
  const _TeamDetail({required this.team, required final  List<Lap> laps}): _laps = laps;
  

@override final  Team team;
 final  List<Lap> _laps;
@override List<Lap> get laps {
  if (_laps is EqualUnmodifiableListView) return _laps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_laps);
}


/// Create a copy of TeamDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeamDetailCopyWith<_TeamDetail> get copyWith => __$TeamDetailCopyWithImpl<_TeamDetail>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeamDetail&&(identical(other.team, team) || other.team == team)&&const DeepCollectionEquality().equals(other._laps, _laps));
}


@override
int get hashCode => Object.hash(runtimeType,team,const DeepCollectionEquality().hash(_laps));

@override
String toString() {
  return 'TeamDetail(team: $team, laps: $laps)';
}


}

/// @nodoc
abstract mixin class _$TeamDetailCopyWith<$Res> implements $TeamDetailCopyWith<$Res> {
  factory _$TeamDetailCopyWith(_TeamDetail value, $Res Function(_TeamDetail) _then) = __$TeamDetailCopyWithImpl;
@override @useResult
$Res call({
 Team team, List<Lap> laps
});


@override $TeamCopyWith<$Res> get team;

}
/// @nodoc
class __$TeamDetailCopyWithImpl<$Res>
    implements _$TeamDetailCopyWith<$Res> {
  __$TeamDetailCopyWithImpl(this._self, this._then);

  final _TeamDetail _self;
  final $Res Function(_TeamDetail) _then;

/// Create a copy of TeamDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? team = null,Object? laps = null,}) {
  return _then(_TeamDetail(
team: null == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as Team,laps: null == laps ? _self._laps : laps // ignore: cast_nullable_to_non_nullable
as List<Lap>,
  ));
}

/// Create a copy of TeamDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamCopyWith<$Res> get team {
  
  return $TeamCopyWith<$Res>(_self.team, (value) {
    return _then(_self.copyWith(team: value));
  });
}
}

// dart format on
