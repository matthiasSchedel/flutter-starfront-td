// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ability.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AbilityDefinition {

 String get id; String get name; String get description; AbilityTargetType get targetType; double get cooldownSeconds; String get effectType; Faction? get faction;
/// Create a copy of AbilityDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbilityDefinitionCopyWith<AbilityDefinition> get copyWith => _$AbilityDefinitionCopyWithImpl<AbilityDefinition>(this as AbilityDefinition, _$identity);

  /// Serializes this AbilityDefinition to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbilityDefinition&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.targetType, targetType) || other.targetType == targetType)&&(identical(other.cooldownSeconds, cooldownSeconds) || other.cooldownSeconds == cooldownSeconds)&&(identical(other.effectType, effectType) || other.effectType == effectType)&&(identical(other.faction, faction) || other.faction == faction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,targetType,cooldownSeconds,effectType,faction);

@override
String toString() {
  return 'AbilityDefinition(id: $id, name: $name, description: $description, targetType: $targetType, cooldownSeconds: $cooldownSeconds, effectType: $effectType, faction: $faction)';
}


}

/// @nodoc
abstract mixin class $AbilityDefinitionCopyWith<$Res>  {
  factory $AbilityDefinitionCopyWith(AbilityDefinition value, $Res Function(AbilityDefinition) _then) = _$AbilityDefinitionCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, AbilityTargetType targetType, double cooldownSeconds, String effectType, Faction? faction
});




}
/// @nodoc
class _$AbilityDefinitionCopyWithImpl<$Res>
    implements $AbilityDefinitionCopyWith<$Res> {
  _$AbilityDefinitionCopyWithImpl(this._self, this._then);

  final AbilityDefinition _self;
  final $Res Function(AbilityDefinition) _then;

/// Create a copy of AbilityDefinition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? targetType = null,Object? cooldownSeconds = null,Object? effectType = null,Object? faction = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,targetType: null == targetType ? _self.targetType : targetType // ignore: cast_nullable_to_non_nullable
as AbilityTargetType,cooldownSeconds: null == cooldownSeconds ? _self.cooldownSeconds : cooldownSeconds // ignore: cast_nullable_to_non_nullable
as double,effectType: null == effectType ? _self.effectType : effectType // ignore: cast_nullable_to_non_nullable
as String,faction: freezed == faction ? _self.faction : faction // ignore: cast_nullable_to_non_nullable
as Faction?,
  ));
}

}


/// Adds pattern-matching-related methods to [AbilityDefinition].
extension AbilityDefinitionPatterns on AbilityDefinition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbilityDefinition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbilityDefinition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbilityDefinition value)  $default,){
final _that = this;
switch (_that) {
case _AbilityDefinition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbilityDefinition value)?  $default,){
final _that = this;
switch (_that) {
case _AbilityDefinition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  AbilityTargetType targetType,  double cooldownSeconds,  String effectType,  Faction? faction)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbilityDefinition() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.targetType,_that.cooldownSeconds,_that.effectType,_that.faction);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  AbilityTargetType targetType,  double cooldownSeconds,  String effectType,  Faction? faction)  $default,) {final _that = this;
switch (_that) {
case _AbilityDefinition():
return $default(_that.id,_that.name,_that.description,_that.targetType,_that.cooldownSeconds,_that.effectType,_that.faction);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  AbilityTargetType targetType,  double cooldownSeconds,  String effectType,  Faction? faction)?  $default,) {final _that = this;
switch (_that) {
case _AbilityDefinition() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.targetType,_that.cooldownSeconds,_that.effectType,_that.faction);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbilityDefinition implements AbilityDefinition {
  const _AbilityDefinition({required this.id, required this.name, required this.description, required this.targetType, required this.cooldownSeconds, required this.effectType, this.faction});
  factory _AbilityDefinition.fromJson(Map<String, dynamic> json) => _$AbilityDefinitionFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override final  AbilityTargetType targetType;
@override final  double cooldownSeconds;
@override final  String effectType;
@override final  Faction? faction;

/// Create a copy of AbilityDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbilityDefinitionCopyWith<_AbilityDefinition> get copyWith => __$AbilityDefinitionCopyWithImpl<_AbilityDefinition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbilityDefinitionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbilityDefinition&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.targetType, targetType) || other.targetType == targetType)&&(identical(other.cooldownSeconds, cooldownSeconds) || other.cooldownSeconds == cooldownSeconds)&&(identical(other.effectType, effectType) || other.effectType == effectType)&&(identical(other.faction, faction) || other.faction == faction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,targetType,cooldownSeconds,effectType,faction);

@override
String toString() {
  return 'AbilityDefinition(id: $id, name: $name, description: $description, targetType: $targetType, cooldownSeconds: $cooldownSeconds, effectType: $effectType, faction: $faction)';
}


}

/// @nodoc
abstract mixin class _$AbilityDefinitionCopyWith<$Res> implements $AbilityDefinitionCopyWith<$Res> {
  factory _$AbilityDefinitionCopyWith(_AbilityDefinition value, $Res Function(_AbilityDefinition) _then) = __$AbilityDefinitionCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, AbilityTargetType targetType, double cooldownSeconds, String effectType, Faction? faction
});




}
/// @nodoc
class __$AbilityDefinitionCopyWithImpl<$Res>
    implements _$AbilityDefinitionCopyWith<$Res> {
  __$AbilityDefinitionCopyWithImpl(this._self, this._then);

  final _AbilityDefinition _self;
  final $Res Function(_AbilityDefinition) _then;

/// Create a copy of AbilityDefinition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? targetType = null,Object? cooldownSeconds = null,Object? effectType = null,Object? faction = freezed,}) {
  return _then(_AbilityDefinition(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,targetType: null == targetType ? _self.targetType : targetType // ignore: cast_nullable_to_non_nullable
as AbilityTargetType,cooldownSeconds: null == cooldownSeconds ? _self.cooldownSeconds : cooldownSeconds // ignore: cast_nullable_to_non_nullable
as double,effectType: null == effectType ? _self.effectType : effectType // ignore: cast_nullable_to_non_nullable
as String,faction: freezed == faction ? _self.faction : faction // ignore: cast_nullable_to_non_nullable
as Faction?,
  ));
}


}

// dart format on
