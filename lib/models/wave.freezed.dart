// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wave.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WaveGroup {

 EnemyType get type; int get count; double get spawnInterval; int get pathIndex;
/// Create a copy of WaveGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaveGroupCopyWith<WaveGroup> get copyWith => _$WaveGroupCopyWithImpl<WaveGroup>(this as WaveGroup, _$identity);

  /// Serializes this WaveGroup to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaveGroup&&(identical(other.type, type) || other.type == type)&&(identical(other.count, count) || other.count == count)&&(identical(other.spawnInterval, spawnInterval) || other.spawnInterval == spawnInterval)&&(identical(other.pathIndex, pathIndex) || other.pathIndex == pathIndex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,count,spawnInterval,pathIndex);

@override
String toString() {
  return 'WaveGroup(type: $type, count: $count, spawnInterval: $spawnInterval, pathIndex: $pathIndex)';
}


}

/// @nodoc
abstract mixin class $WaveGroupCopyWith<$Res>  {
  factory $WaveGroupCopyWith(WaveGroup value, $Res Function(WaveGroup) _then) = _$WaveGroupCopyWithImpl;
@useResult
$Res call({
 EnemyType type, int count, double spawnInterval, int pathIndex
});




}
/// @nodoc
class _$WaveGroupCopyWithImpl<$Res>
    implements $WaveGroupCopyWith<$Res> {
  _$WaveGroupCopyWithImpl(this._self, this._then);

  final WaveGroup _self;
  final $Res Function(WaveGroup) _then;

/// Create a copy of WaveGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? count = null,Object? spawnInterval = null,Object? pathIndex = null,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EnemyType,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,spawnInterval: null == spawnInterval ? _self.spawnInterval : spawnInterval // ignore: cast_nullable_to_non_nullable
as double,pathIndex: null == pathIndex ? _self.pathIndex : pathIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WaveGroup].
extension WaveGroupPatterns on WaveGroup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WaveGroup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WaveGroup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WaveGroup value)  $default,){
final _that = this;
switch (_that) {
case _WaveGroup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WaveGroup value)?  $default,){
final _that = this;
switch (_that) {
case _WaveGroup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EnemyType type,  int count,  double spawnInterval,  int pathIndex)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WaveGroup() when $default != null:
return $default(_that.type,_that.count,_that.spawnInterval,_that.pathIndex);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EnemyType type,  int count,  double spawnInterval,  int pathIndex)  $default,) {final _that = this;
switch (_that) {
case _WaveGroup():
return $default(_that.type,_that.count,_that.spawnInterval,_that.pathIndex);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EnemyType type,  int count,  double spawnInterval,  int pathIndex)?  $default,) {final _that = this;
switch (_that) {
case _WaveGroup() when $default != null:
return $default(_that.type,_that.count,_that.spawnInterval,_that.pathIndex);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WaveGroup implements WaveGroup {
  const _WaveGroup({required this.type, required this.count, required this.spawnInterval, required this.pathIndex});
  factory _WaveGroup.fromJson(Map<String, dynamic> json) => _$WaveGroupFromJson(json);

@override final  EnemyType type;
@override final  int count;
@override final  double spawnInterval;
@override final  int pathIndex;

/// Create a copy of WaveGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WaveGroupCopyWith<_WaveGroup> get copyWith => __$WaveGroupCopyWithImpl<_WaveGroup>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WaveGroupToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WaveGroup&&(identical(other.type, type) || other.type == type)&&(identical(other.count, count) || other.count == count)&&(identical(other.spawnInterval, spawnInterval) || other.spawnInterval == spawnInterval)&&(identical(other.pathIndex, pathIndex) || other.pathIndex == pathIndex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,count,spawnInterval,pathIndex);

@override
String toString() {
  return 'WaveGroup(type: $type, count: $count, spawnInterval: $spawnInterval, pathIndex: $pathIndex)';
}


}

/// @nodoc
abstract mixin class _$WaveGroupCopyWith<$Res> implements $WaveGroupCopyWith<$Res> {
  factory _$WaveGroupCopyWith(_WaveGroup value, $Res Function(_WaveGroup) _then) = __$WaveGroupCopyWithImpl;
@override @useResult
$Res call({
 EnemyType type, int count, double spawnInterval, int pathIndex
});




}
/// @nodoc
class __$WaveGroupCopyWithImpl<$Res>
    implements _$WaveGroupCopyWith<$Res> {
  __$WaveGroupCopyWithImpl(this._self, this._then);

  final _WaveGroup _self;
  final $Res Function(_WaveGroup) _then;

/// Create a copy of WaveGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? count = null,Object? spawnInterval = null,Object? pathIndex = null,}) {
  return _then(_WaveGroup(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EnemyType,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,spawnInterval: null == spawnInterval ? _self.spawnInterval : spawnInterval // ignore: cast_nullable_to_non_nullable
as double,pathIndex: null == pathIndex ? _self.pathIndex : pathIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$Wave {

 int get waveNumber; List<WaveGroup> get groups; double get timeBetweenGroups; double get baseReward;
/// Create a copy of Wave
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaveCopyWith<Wave> get copyWith => _$WaveCopyWithImpl<Wave>(this as Wave, _$identity);

  /// Serializes this Wave to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Wave&&(identical(other.waveNumber, waveNumber) || other.waveNumber == waveNumber)&&const DeepCollectionEquality().equals(other.groups, groups)&&(identical(other.timeBetweenGroups, timeBetweenGroups) || other.timeBetweenGroups == timeBetweenGroups)&&(identical(other.baseReward, baseReward) || other.baseReward == baseReward));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,waveNumber,const DeepCollectionEquality().hash(groups),timeBetweenGroups,baseReward);

@override
String toString() {
  return 'Wave(waveNumber: $waveNumber, groups: $groups, timeBetweenGroups: $timeBetweenGroups, baseReward: $baseReward)';
}


}

/// @nodoc
abstract mixin class $WaveCopyWith<$Res>  {
  factory $WaveCopyWith(Wave value, $Res Function(Wave) _then) = _$WaveCopyWithImpl;
@useResult
$Res call({
 int waveNumber, List<WaveGroup> groups, double timeBetweenGroups, double baseReward
});




}
/// @nodoc
class _$WaveCopyWithImpl<$Res>
    implements $WaveCopyWith<$Res> {
  _$WaveCopyWithImpl(this._self, this._then);

  final Wave _self;
  final $Res Function(Wave) _then;

/// Create a copy of Wave
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? waveNumber = null,Object? groups = null,Object? timeBetweenGroups = null,Object? baseReward = null,}) {
  return _then(_self.copyWith(
waveNumber: null == waveNumber ? _self.waveNumber : waveNumber // ignore: cast_nullable_to_non_nullable
as int,groups: null == groups ? _self.groups : groups // ignore: cast_nullable_to_non_nullable
as List<WaveGroup>,timeBetweenGroups: null == timeBetweenGroups ? _self.timeBetweenGroups : timeBetweenGroups // ignore: cast_nullable_to_non_nullable
as double,baseReward: null == baseReward ? _self.baseReward : baseReward // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [Wave].
extension WavePatterns on Wave {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Wave value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Wave() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Wave value)  $default,){
final _that = this;
switch (_that) {
case _Wave():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Wave value)?  $default,){
final _that = this;
switch (_that) {
case _Wave() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int waveNumber,  List<WaveGroup> groups,  double timeBetweenGroups,  double baseReward)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Wave() when $default != null:
return $default(_that.waveNumber,_that.groups,_that.timeBetweenGroups,_that.baseReward);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int waveNumber,  List<WaveGroup> groups,  double timeBetweenGroups,  double baseReward)  $default,) {final _that = this;
switch (_that) {
case _Wave():
return $default(_that.waveNumber,_that.groups,_that.timeBetweenGroups,_that.baseReward);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int waveNumber,  List<WaveGroup> groups,  double timeBetweenGroups,  double baseReward)?  $default,) {final _that = this;
switch (_that) {
case _Wave() when $default != null:
return $default(_that.waveNumber,_that.groups,_that.timeBetweenGroups,_that.baseReward);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Wave implements Wave {
  const _Wave({required this.waveNumber, required final  List<WaveGroup> groups, required this.timeBetweenGroups, required this.baseReward}): _groups = groups;
  factory _Wave.fromJson(Map<String, dynamic> json) => _$WaveFromJson(json);

@override final  int waveNumber;
 final  List<WaveGroup> _groups;
@override List<WaveGroup> get groups {
  if (_groups is EqualUnmodifiableListView) return _groups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_groups);
}

@override final  double timeBetweenGroups;
@override final  double baseReward;

/// Create a copy of Wave
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WaveCopyWith<_Wave> get copyWith => __$WaveCopyWithImpl<_Wave>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WaveToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Wave&&(identical(other.waveNumber, waveNumber) || other.waveNumber == waveNumber)&&const DeepCollectionEquality().equals(other._groups, _groups)&&(identical(other.timeBetweenGroups, timeBetweenGroups) || other.timeBetweenGroups == timeBetweenGroups)&&(identical(other.baseReward, baseReward) || other.baseReward == baseReward));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,waveNumber,const DeepCollectionEquality().hash(_groups),timeBetweenGroups,baseReward);

@override
String toString() {
  return 'Wave(waveNumber: $waveNumber, groups: $groups, timeBetweenGroups: $timeBetweenGroups, baseReward: $baseReward)';
}


}

/// @nodoc
abstract mixin class _$WaveCopyWith<$Res> implements $WaveCopyWith<$Res> {
  factory _$WaveCopyWith(_Wave value, $Res Function(_Wave) _then) = __$WaveCopyWithImpl;
@override @useResult
$Res call({
 int waveNumber, List<WaveGroup> groups, double timeBetweenGroups, double baseReward
});




}
/// @nodoc
class __$WaveCopyWithImpl<$Res>
    implements _$WaveCopyWith<$Res> {
  __$WaveCopyWithImpl(this._self, this._then);

  final _Wave _self;
  final $Res Function(_Wave) _then;

/// Create a copy of Wave
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? waveNumber = null,Object? groups = null,Object? timeBetweenGroups = null,Object? baseReward = null,}) {
  return _then(_Wave(
waveNumber: null == waveNumber ? _self.waveNumber : waveNumber // ignore: cast_nullable_to_non_nullable
as int,groups: null == groups ? _self._groups : groups // ignore: cast_nullable_to_non_nullable
as List<WaveGroup>,timeBetweenGroups: null == timeBetweenGroups ? _self.timeBetweenGroups : timeBetweenGroups // ignore: cast_nullable_to_non_nullable
as double,baseReward: null == baseReward ? _self.baseReward : baseReward // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
