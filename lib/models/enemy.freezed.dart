// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'enemy.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EnemyDefinition {

 String get id; EnemyType get type; double get hp; double get speed; double get armor; ResistanceType get resistanceType; int get goldReward; double get shield; double get healingPerSecond;
/// Create a copy of EnemyDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnemyDefinitionCopyWith<EnemyDefinition> get copyWith => _$EnemyDefinitionCopyWithImpl<EnemyDefinition>(this as EnemyDefinition, _$identity);

  /// Serializes this EnemyDefinition to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnemyDefinition&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.hp, hp) || other.hp == hp)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.armor, armor) || other.armor == armor)&&(identical(other.resistanceType, resistanceType) || other.resistanceType == resistanceType)&&(identical(other.goldReward, goldReward) || other.goldReward == goldReward)&&(identical(other.shield, shield) || other.shield == shield)&&(identical(other.healingPerSecond, healingPerSecond) || other.healingPerSecond == healingPerSecond));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,hp,speed,armor,resistanceType,goldReward,shield,healingPerSecond);

@override
String toString() {
  return 'EnemyDefinition(id: $id, type: $type, hp: $hp, speed: $speed, armor: $armor, resistanceType: $resistanceType, goldReward: $goldReward, shield: $shield, healingPerSecond: $healingPerSecond)';
}


}

/// @nodoc
abstract mixin class $EnemyDefinitionCopyWith<$Res>  {
  factory $EnemyDefinitionCopyWith(EnemyDefinition value, $Res Function(EnemyDefinition) _then) = _$EnemyDefinitionCopyWithImpl;
@useResult
$Res call({
 String id, EnemyType type, double hp, double speed, double armor, ResistanceType resistanceType, int goldReward, double shield, double healingPerSecond
});




}
/// @nodoc
class _$EnemyDefinitionCopyWithImpl<$Res>
    implements $EnemyDefinitionCopyWith<$Res> {
  _$EnemyDefinitionCopyWithImpl(this._self, this._then);

  final EnemyDefinition _self;
  final $Res Function(EnemyDefinition) _then;

/// Create a copy of EnemyDefinition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? hp = null,Object? speed = null,Object? armor = null,Object? resistanceType = null,Object? goldReward = null,Object? shield = null,Object? healingPerSecond = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EnemyType,hp: null == hp ? _self.hp : hp // ignore: cast_nullable_to_non_nullable
as double,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,armor: null == armor ? _self.armor : armor // ignore: cast_nullable_to_non_nullable
as double,resistanceType: null == resistanceType ? _self.resistanceType : resistanceType // ignore: cast_nullable_to_non_nullable
as ResistanceType,goldReward: null == goldReward ? _self.goldReward : goldReward // ignore: cast_nullable_to_non_nullable
as int,shield: null == shield ? _self.shield : shield // ignore: cast_nullable_to_non_nullable
as double,healingPerSecond: null == healingPerSecond ? _self.healingPerSecond : healingPerSecond // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [EnemyDefinition].
extension EnemyDefinitionPatterns on EnemyDefinition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EnemyDefinition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EnemyDefinition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EnemyDefinition value)  $default,){
final _that = this;
switch (_that) {
case _EnemyDefinition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EnemyDefinition value)?  $default,){
final _that = this;
switch (_that) {
case _EnemyDefinition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  EnemyType type,  double hp,  double speed,  double armor,  ResistanceType resistanceType,  int goldReward,  double shield,  double healingPerSecond)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EnemyDefinition() when $default != null:
return $default(_that.id,_that.type,_that.hp,_that.speed,_that.armor,_that.resistanceType,_that.goldReward,_that.shield,_that.healingPerSecond);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  EnemyType type,  double hp,  double speed,  double armor,  ResistanceType resistanceType,  int goldReward,  double shield,  double healingPerSecond)  $default,) {final _that = this;
switch (_that) {
case _EnemyDefinition():
return $default(_that.id,_that.type,_that.hp,_that.speed,_that.armor,_that.resistanceType,_that.goldReward,_that.shield,_that.healingPerSecond);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  EnemyType type,  double hp,  double speed,  double armor,  ResistanceType resistanceType,  int goldReward,  double shield,  double healingPerSecond)?  $default,) {final _that = this;
switch (_that) {
case _EnemyDefinition() when $default != null:
return $default(_that.id,_that.type,_that.hp,_that.speed,_that.armor,_that.resistanceType,_that.goldReward,_that.shield,_that.healingPerSecond);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EnemyDefinition implements EnemyDefinition {
  const _EnemyDefinition({required this.id, required this.type, required this.hp, required this.speed, required this.armor, required this.resistanceType, required this.goldReward, this.shield = 0, this.healingPerSecond = 0});
  factory _EnemyDefinition.fromJson(Map<String, dynamic> json) => _$EnemyDefinitionFromJson(json);

@override final  String id;
@override final  EnemyType type;
@override final  double hp;
@override final  double speed;
@override final  double armor;
@override final  ResistanceType resistanceType;
@override final  int goldReward;
@override@JsonKey() final  double shield;
@override@JsonKey() final  double healingPerSecond;

/// Create a copy of EnemyDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnemyDefinitionCopyWith<_EnemyDefinition> get copyWith => __$EnemyDefinitionCopyWithImpl<_EnemyDefinition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EnemyDefinitionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EnemyDefinition&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.hp, hp) || other.hp == hp)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.armor, armor) || other.armor == armor)&&(identical(other.resistanceType, resistanceType) || other.resistanceType == resistanceType)&&(identical(other.goldReward, goldReward) || other.goldReward == goldReward)&&(identical(other.shield, shield) || other.shield == shield)&&(identical(other.healingPerSecond, healingPerSecond) || other.healingPerSecond == healingPerSecond));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,hp,speed,armor,resistanceType,goldReward,shield,healingPerSecond);

@override
String toString() {
  return 'EnemyDefinition(id: $id, type: $type, hp: $hp, speed: $speed, armor: $armor, resistanceType: $resistanceType, goldReward: $goldReward, shield: $shield, healingPerSecond: $healingPerSecond)';
}


}

/// @nodoc
abstract mixin class _$EnemyDefinitionCopyWith<$Res> implements $EnemyDefinitionCopyWith<$Res> {
  factory _$EnemyDefinitionCopyWith(_EnemyDefinition value, $Res Function(_EnemyDefinition) _then) = __$EnemyDefinitionCopyWithImpl;
@override @useResult
$Res call({
 String id, EnemyType type, double hp, double speed, double armor, ResistanceType resistanceType, int goldReward, double shield, double healingPerSecond
});




}
/// @nodoc
class __$EnemyDefinitionCopyWithImpl<$Res>
    implements _$EnemyDefinitionCopyWith<$Res> {
  __$EnemyDefinitionCopyWithImpl(this._self, this._then);

  final _EnemyDefinition _self;
  final $Res Function(_EnemyDefinition) _then;

/// Create a copy of EnemyDefinition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? hp = null,Object? speed = null,Object? armor = null,Object? resistanceType = null,Object? goldReward = null,Object? shield = null,Object? healingPerSecond = null,}) {
  return _then(_EnemyDefinition(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EnemyType,hp: null == hp ? _self.hp : hp // ignore: cast_nullable_to_non_nullable
as double,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,armor: null == armor ? _self.armor : armor // ignore: cast_nullable_to_non_nullable
as double,resistanceType: null == resistanceType ? _self.resistanceType : resistanceType // ignore: cast_nullable_to_non_nullable
as ResistanceType,goldReward: null == goldReward ? _self.goldReward : goldReward // ignore: cast_nullable_to_non_nullable
as int,shield: null == shield ? _self.shield : shield // ignore: cast_nullable_to_non_nullable
as double,healingPerSecond: null == healingPerSecond ? _self.healingPerSecond : healingPerSecond // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
