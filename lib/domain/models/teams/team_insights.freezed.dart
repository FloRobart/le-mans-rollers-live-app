// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'team_insights.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LapStatistics {

/// Mean duration of the laps, breaks excluded. Null while no lap time is known.
 Duration? get averageLapTime;/// Duration the lap in progress should take, from the recent pace of the team.
 Duration? get expectedLapTime;/// Difference between the last lap and the one before: negative when the team got faster.
 Duration? get lastLapDelta;
/// Create a copy of LapStatistics
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LapStatisticsCopyWith<LapStatistics> get copyWith => _$LapStatisticsCopyWithImpl<LapStatistics>(this as LapStatistics, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LapStatistics&&(identical(other.averageLapTime, averageLapTime) || other.averageLapTime == averageLapTime)&&(identical(other.expectedLapTime, expectedLapTime) || other.expectedLapTime == expectedLapTime)&&(identical(other.lastLapDelta, lastLapDelta) || other.lastLapDelta == lastLapDelta));
}


@override
int get hashCode => Object.hash(runtimeType,averageLapTime,expectedLapTime,lastLapDelta);

@override
String toString() {
  return 'LapStatistics(averageLapTime: $averageLapTime, expectedLapTime: $expectedLapTime, lastLapDelta: $lastLapDelta)';
}


}

/// @nodoc
abstract mixin class $LapStatisticsCopyWith<$Res>  {
  factory $LapStatisticsCopyWith(LapStatistics value, $Res Function(LapStatistics) _then) = _$LapStatisticsCopyWithImpl;
@useResult
$Res call({
 Duration? averageLapTime, Duration? expectedLapTime, Duration? lastLapDelta
});




}
/// @nodoc
class _$LapStatisticsCopyWithImpl<$Res>
    implements $LapStatisticsCopyWith<$Res> {
  _$LapStatisticsCopyWithImpl(this._self, this._then);

  final LapStatistics _self;
  final $Res Function(LapStatistics) _then;

/// Create a copy of LapStatistics
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? averageLapTime = freezed,Object? expectedLapTime = freezed,Object? lastLapDelta = freezed,}) {
  return _then(_self.copyWith(
averageLapTime: freezed == averageLapTime ? _self.averageLapTime : averageLapTime // ignore: cast_nullable_to_non_nullable
as Duration?,expectedLapTime: freezed == expectedLapTime ? _self.expectedLapTime : expectedLapTime // ignore: cast_nullable_to_non_nullable
as Duration?,lastLapDelta: freezed == lastLapDelta ? _self.lastLapDelta : lastLapDelta // ignore: cast_nullable_to_non_nullable
as Duration?,
  ));
}

}


/// Adds pattern-matching-related methods to [LapStatistics].
extension LapStatisticsPatterns on LapStatistics {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LapStatistics value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LapStatistics() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LapStatistics value)  $default,){
final _that = this;
switch (_that) {
case _LapStatistics():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LapStatistics value)?  $default,){
final _that = this;
switch (_that) {
case _LapStatistics() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Duration? averageLapTime,  Duration? expectedLapTime,  Duration? lastLapDelta)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LapStatistics() when $default != null:
return $default(_that.averageLapTime,_that.expectedLapTime,_that.lastLapDelta);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Duration? averageLapTime,  Duration? expectedLapTime,  Duration? lastLapDelta)  $default,) {final _that = this;
switch (_that) {
case _LapStatistics():
return $default(_that.averageLapTime,_that.expectedLapTime,_that.lastLapDelta);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Duration? averageLapTime,  Duration? expectedLapTime,  Duration? lastLapDelta)?  $default,) {final _that = this;
switch (_that) {
case _LapStatistics() when $default != null:
return $default(_that.averageLapTime,_that.expectedLapTime,_that.lastLapDelta);case _:
  return null;

}
}

}

/// @nodoc


class _LapStatistics implements LapStatistics {
  const _LapStatistics({required this.averageLapTime, required this.expectedLapTime, required this.lastLapDelta});
  

/// Mean duration of the laps, breaks excluded. Null while no lap time is known.
@override final  Duration? averageLapTime;
/// Duration the lap in progress should take, from the recent pace of the team.
@override final  Duration? expectedLapTime;
/// Difference between the last lap and the one before: negative when the team got faster.
@override final  Duration? lastLapDelta;

/// Create a copy of LapStatistics
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LapStatisticsCopyWith<_LapStatistics> get copyWith => __$LapStatisticsCopyWithImpl<_LapStatistics>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LapStatistics&&(identical(other.averageLapTime, averageLapTime) || other.averageLapTime == averageLapTime)&&(identical(other.expectedLapTime, expectedLapTime) || other.expectedLapTime == expectedLapTime)&&(identical(other.lastLapDelta, lastLapDelta) || other.lastLapDelta == lastLapDelta));
}


@override
int get hashCode => Object.hash(runtimeType,averageLapTime,expectedLapTime,lastLapDelta);

@override
String toString() {
  return 'LapStatistics(averageLapTime: $averageLapTime, expectedLapTime: $expectedLapTime, lastLapDelta: $lastLapDelta)';
}


}

/// @nodoc
abstract mixin class _$LapStatisticsCopyWith<$Res> implements $LapStatisticsCopyWith<$Res> {
  factory _$LapStatisticsCopyWith(_LapStatistics value, $Res Function(_LapStatistics) _then) = __$LapStatisticsCopyWithImpl;
@override @useResult
$Res call({
 Duration? averageLapTime, Duration? expectedLapTime, Duration? lastLapDelta
});




}
/// @nodoc
class __$LapStatisticsCopyWithImpl<$Res>
    implements _$LapStatisticsCopyWith<$Res> {
  __$LapStatisticsCopyWithImpl(this._self, this._then);

  final _LapStatistics _self;
  final $Res Function(_LapStatistics) _then;

/// Create a copy of LapStatistics
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? averageLapTime = freezed,Object? expectedLapTime = freezed,Object? lastLapDelta = freezed,}) {
  return _then(_LapStatistics(
averageLapTime: freezed == averageLapTime ? _self.averageLapTime : averageLapTime // ignore: cast_nullable_to_non_nullable
as Duration?,expectedLapTime: freezed == expectedLapTime ? _self.expectedLapTime : expectedLapTime // ignore: cast_nullable_to_non_nullable
as Duration?,lastLapDelta: freezed == lastLapDelta ? _self.lastLapDelta : lastLapDelta // ignore: cast_nullable_to_non_nullable
as Duration?,
  ));
}


}

/// @nodoc
mixin _$TeamGap {

 Team get neighbor;/// Number of laps separating the two teams, zero when they are in the same lap.
 int get lapsDifference;/// Time separating the two teams when they are in the same lap, null otherwise.
 Duration? get timeDifference;
/// Create a copy of TeamGap
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamGapCopyWith<TeamGap> get copyWith => _$TeamGapCopyWithImpl<TeamGap>(this as TeamGap, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamGap&&(identical(other.neighbor, neighbor) || other.neighbor == neighbor)&&(identical(other.lapsDifference, lapsDifference) || other.lapsDifference == lapsDifference)&&(identical(other.timeDifference, timeDifference) || other.timeDifference == timeDifference));
}


@override
int get hashCode => Object.hash(runtimeType,neighbor,lapsDifference,timeDifference);

@override
String toString() {
  return 'TeamGap(neighbor: $neighbor, lapsDifference: $lapsDifference, timeDifference: $timeDifference)';
}


}

/// @nodoc
abstract mixin class $TeamGapCopyWith<$Res>  {
  factory $TeamGapCopyWith(TeamGap value, $Res Function(TeamGap) _then) = _$TeamGapCopyWithImpl;
@useResult
$Res call({
 Team neighbor, int lapsDifference, Duration? timeDifference
});


$TeamCopyWith<$Res> get neighbor;

}
/// @nodoc
class _$TeamGapCopyWithImpl<$Res>
    implements $TeamGapCopyWith<$Res> {
  _$TeamGapCopyWithImpl(this._self, this._then);

  final TeamGap _self;
  final $Res Function(TeamGap) _then;

/// Create a copy of TeamGap
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? neighbor = null,Object? lapsDifference = null,Object? timeDifference = freezed,}) {
  return _then(_self.copyWith(
neighbor: null == neighbor ? _self.neighbor : neighbor // ignore: cast_nullable_to_non_nullable
as Team,lapsDifference: null == lapsDifference ? _self.lapsDifference : lapsDifference // ignore: cast_nullable_to_non_nullable
as int,timeDifference: freezed == timeDifference ? _self.timeDifference : timeDifference // ignore: cast_nullable_to_non_nullable
as Duration?,
  ));
}
/// Create a copy of TeamGap
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamCopyWith<$Res> get neighbor {
  
  return $TeamCopyWith<$Res>(_self.neighbor, (value) {
    return _then(_self.copyWith(neighbor: value));
  });
}
}


/// Adds pattern-matching-related methods to [TeamGap].
extension TeamGapPatterns on TeamGap {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeamGap value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeamGap() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeamGap value)  $default,){
final _that = this;
switch (_that) {
case _TeamGap():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeamGap value)?  $default,){
final _that = this;
switch (_that) {
case _TeamGap() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Team neighbor,  int lapsDifference,  Duration? timeDifference)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeamGap() when $default != null:
return $default(_that.neighbor,_that.lapsDifference,_that.timeDifference);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Team neighbor,  int lapsDifference,  Duration? timeDifference)  $default,) {final _that = this;
switch (_that) {
case _TeamGap():
return $default(_that.neighbor,_that.lapsDifference,_that.timeDifference);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Team neighbor,  int lapsDifference,  Duration? timeDifference)?  $default,) {final _that = this;
switch (_that) {
case _TeamGap() when $default != null:
return $default(_that.neighbor,_that.lapsDifference,_that.timeDifference);case _:
  return null;

}
}

}

/// @nodoc


class _TeamGap implements TeamGap {
  const _TeamGap({required this.neighbor, required this.lapsDifference, required this.timeDifference});
  

@override final  Team neighbor;
/// Number of laps separating the two teams, zero when they are in the same lap.
@override final  int lapsDifference;
/// Time separating the two teams when they are in the same lap, null otherwise.
@override final  Duration? timeDifference;

/// Create a copy of TeamGap
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeamGapCopyWith<_TeamGap> get copyWith => __$TeamGapCopyWithImpl<_TeamGap>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeamGap&&(identical(other.neighbor, neighbor) || other.neighbor == neighbor)&&(identical(other.lapsDifference, lapsDifference) || other.lapsDifference == lapsDifference)&&(identical(other.timeDifference, timeDifference) || other.timeDifference == timeDifference));
}


@override
int get hashCode => Object.hash(runtimeType,neighbor,lapsDifference,timeDifference);

@override
String toString() {
  return 'TeamGap(neighbor: $neighbor, lapsDifference: $lapsDifference, timeDifference: $timeDifference)';
}


}

/// @nodoc
abstract mixin class _$TeamGapCopyWith<$Res> implements $TeamGapCopyWith<$Res> {
  factory _$TeamGapCopyWith(_TeamGap value, $Res Function(_TeamGap) _then) = __$TeamGapCopyWithImpl;
@override @useResult
$Res call({
 Team neighbor, int lapsDifference, Duration? timeDifference
});


@override $TeamCopyWith<$Res> get neighbor;

}
/// @nodoc
class __$TeamGapCopyWithImpl<$Res>
    implements _$TeamGapCopyWith<$Res> {
  __$TeamGapCopyWithImpl(this._self, this._then);

  final _TeamGap _self;
  final $Res Function(_TeamGap) _then;

/// Create a copy of TeamGap
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? neighbor = null,Object? lapsDifference = null,Object? timeDifference = freezed,}) {
  return _then(_TeamGap(
neighbor: null == neighbor ? _self.neighbor : neighbor // ignore: cast_nullable_to_non_nullable
as Team,lapsDifference: null == lapsDifference ? _self.lapsDifference : lapsDifference // ignore: cast_nullable_to_non_nullable
as int,timeDifference: freezed == timeDifference ? _self.timeDifference : timeDifference // ignore: cast_nullable_to_non_nullable
as Duration?,
  ));
}

/// Create a copy of TeamGap
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamCopyWith<$Res> get neighbor {
  
  return $TeamCopyWith<$Res>(_self.neighbor, (value) {
    return _then(_self.copyWith(neighbor: value));
  });
}
}

/// @nodoc
mixin _$TeamGaps {

/// Team ranked just before, null for the leader.
 TeamGap? get ahead;/// Team ranked just after, null for the last team.
 TeamGap? get behind;
/// Create a copy of TeamGaps
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamGapsCopyWith<TeamGaps> get copyWith => _$TeamGapsCopyWithImpl<TeamGaps>(this as TeamGaps, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamGaps&&(identical(other.ahead, ahead) || other.ahead == ahead)&&(identical(other.behind, behind) || other.behind == behind));
}


@override
int get hashCode => Object.hash(runtimeType,ahead,behind);

@override
String toString() {
  return 'TeamGaps(ahead: $ahead, behind: $behind)';
}


}

/// @nodoc
abstract mixin class $TeamGapsCopyWith<$Res>  {
  factory $TeamGapsCopyWith(TeamGaps value, $Res Function(TeamGaps) _then) = _$TeamGapsCopyWithImpl;
@useResult
$Res call({
 TeamGap? ahead, TeamGap? behind
});


$TeamGapCopyWith<$Res>? get ahead;$TeamGapCopyWith<$Res>? get behind;

}
/// @nodoc
class _$TeamGapsCopyWithImpl<$Res>
    implements $TeamGapsCopyWith<$Res> {
  _$TeamGapsCopyWithImpl(this._self, this._then);

  final TeamGaps _self;
  final $Res Function(TeamGaps) _then;

/// Create a copy of TeamGaps
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ahead = freezed,Object? behind = freezed,}) {
  return _then(_self.copyWith(
ahead: freezed == ahead ? _self.ahead : ahead // ignore: cast_nullable_to_non_nullable
as TeamGap?,behind: freezed == behind ? _self.behind : behind // ignore: cast_nullable_to_non_nullable
as TeamGap?,
  ));
}
/// Create a copy of TeamGaps
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamGapCopyWith<$Res>? get ahead {
    if (_self.ahead == null) {
    return null;
  }

  return $TeamGapCopyWith<$Res>(_self.ahead!, (value) {
    return _then(_self.copyWith(ahead: value));
  });
}/// Create a copy of TeamGaps
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamGapCopyWith<$Res>? get behind {
    if (_self.behind == null) {
    return null;
  }

  return $TeamGapCopyWith<$Res>(_self.behind!, (value) {
    return _then(_self.copyWith(behind: value));
  });
}
}


/// Adds pattern-matching-related methods to [TeamGaps].
extension TeamGapsPatterns on TeamGaps {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeamGaps value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeamGaps() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeamGaps value)  $default,){
final _that = this;
switch (_that) {
case _TeamGaps():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeamGaps value)?  $default,){
final _that = this;
switch (_that) {
case _TeamGaps() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TeamGap? ahead,  TeamGap? behind)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeamGaps() when $default != null:
return $default(_that.ahead,_that.behind);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TeamGap? ahead,  TeamGap? behind)  $default,) {final _that = this;
switch (_that) {
case _TeamGaps():
return $default(_that.ahead,_that.behind);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TeamGap? ahead,  TeamGap? behind)?  $default,) {final _that = this;
switch (_that) {
case _TeamGaps() when $default != null:
return $default(_that.ahead,_that.behind);case _:
  return null;

}
}

}

/// @nodoc


class _TeamGaps implements TeamGaps {
  const _TeamGaps({required this.ahead, required this.behind});
  

/// Team ranked just before, null for the leader.
@override final  TeamGap? ahead;
/// Team ranked just after, null for the last team.
@override final  TeamGap? behind;

/// Create a copy of TeamGaps
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeamGapsCopyWith<_TeamGaps> get copyWith => __$TeamGapsCopyWithImpl<_TeamGaps>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeamGaps&&(identical(other.ahead, ahead) || other.ahead == ahead)&&(identical(other.behind, behind) || other.behind == behind));
}


@override
int get hashCode => Object.hash(runtimeType,ahead,behind);

@override
String toString() {
  return 'TeamGaps(ahead: $ahead, behind: $behind)';
}


}

/// @nodoc
abstract mixin class _$TeamGapsCopyWith<$Res> implements $TeamGapsCopyWith<$Res> {
  factory _$TeamGapsCopyWith(_TeamGaps value, $Res Function(_TeamGaps) _then) = __$TeamGapsCopyWithImpl;
@override @useResult
$Res call({
 TeamGap? ahead, TeamGap? behind
});


@override $TeamGapCopyWith<$Res>? get ahead;@override $TeamGapCopyWith<$Res>? get behind;

}
/// @nodoc
class __$TeamGapsCopyWithImpl<$Res>
    implements _$TeamGapsCopyWith<$Res> {
  __$TeamGapsCopyWithImpl(this._self, this._then);

  final _TeamGaps _self;
  final $Res Function(_TeamGaps) _then;

/// Create a copy of TeamGaps
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ahead = freezed,Object? behind = freezed,}) {
  return _then(_TeamGaps(
ahead: freezed == ahead ? _self.ahead : ahead // ignore: cast_nullable_to_non_nullable
as TeamGap?,behind: freezed == behind ? _self.behind : behind // ignore: cast_nullable_to_non_nullable
as TeamGap?,
  ));
}

/// Create a copy of TeamGaps
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamGapCopyWith<$Res>? get ahead {
    if (_self.ahead == null) {
    return null;
  }

  return $TeamGapCopyWith<$Res>(_self.ahead!, (value) {
    return _then(_self.copyWith(ahead: value));
  });
}/// Create a copy of TeamGaps
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamGapCopyWith<$Res>? get behind {
    if (_self.behind == null) {
    return null;
  }

  return $TeamGapCopyWith<$Res>(_self.behind!, (value) {
    return _then(_self.copyWith(behind: value));
  });
}
}

// dart format on
