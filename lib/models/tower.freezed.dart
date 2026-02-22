// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tower.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TowerDefinition {

 String get id; Faction get faction; String get name; TowerArchetype get archetype; int get baseCost; Map<String, double> get baseStats; UpgradeNode get upgradeRoot; List<UpgradeNode> get upgradeNodes; String get placeholderColor; String get defaultTargeting; ProjectileFamily get projectileFamily;
/// Create a copy of TowerDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TowerDefinitionCopyWith<TowerDefinition> get copyWith => _$TowerDefinitionCopyWithImpl<TowerDefinition>(this as TowerDefinition, _$identity);

  /// Serializes this TowerDefinition to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TowerDefinition&&(identical(other.id, id) || other.id == id)&&(identical(other.faction, faction) || other.faction == faction)&&(identical(other.name, name) || other.name == name)&&(identical(other.archetype, archetype) || other.archetype == archetype)&&(identical(other.baseCost, baseCost) || other.baseCost == baseCost)&&const DeepCollectionEquality().equals(other.baseStats, baseStats)&&(identical(other.upgradeRoot, upgradeRoot) || other.upgradeRoot == upgradeRoot)&&const DeepCollectionEquality().equals(other.upgradeNodes, upgradeNodes)&&(identical(other.placeholderColor, placeholderColor) || other.placeholderColor == placeholderColor)&&(identical(other.defaultTargeting, defaultTargeting) || other.defaultTargeting == defaultTargeting)&&(identical(other.projectileFamily, projectileFamily) || other.projectileFamily == projectileFamily));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,faction,name,archetype,baseCost,const DeepCollectionEquality().hash(baseStats),upgradeRoot,const DeepCollectionEquality().hash(upgradeNodes),placeholderColor,defaultTargeting,projectileFamily);

@override
String toString() {
  return 'TowerDefinition(id: $id, faction: $faction, name: $name, archetype: $archetype, baseCost: $baseCost, baseStats: $baseStats, upgradeRoot: $upgradeRoot, upgradeNodes: $upgradeNodes, placeholderColor: $placeholderColor, defaultTargeting: $defaultTargeting, projectileFamily: $projectileFamily)';
}


}

/// @nodoc
abstract mixin class $TowerDefinitionCopyWith<$Res>  {
  factory $TowerDefinitionCopyWith(TowerDefinition value, $Res Function(TowerDefinition) _then) = _$TowerDefinitionCopyWithImpl;
@useResult
$Res call({
 String id, Faction faction, String name, TowerArchetype archetype, int baseCost, Map<String, double> baseStats, UpgradeNode upgradeRoot, List<UpgradeNode> upgradeNodes, String placeholderColor, String defaultTargeting, ProjectileFamily projectileFamily
});


$UpgradeNodeCopyWith<$Res> get upgradeRoot;

}
/// @nodoc
class _$TowerDefinitionCopyWithImpl<$Res>
    implements $TowerDefinitionCopyWith<$Res> {
  _$TowerDefinitionCopyWithImpl(this._self, this._then);

  final TowerDefinition _self;
  final $Res Function(TowerDefinition) _then;

/// Create a copy of TowerDefinition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? faction = null,Object? name = null,Object? archetype = null,Object? baseCost = null,Object? baseStats = null,Object? upgradeRoot = null,Object? upgradeNodes = null,Object? placeholderColor = null,Object? defaultTargeting = null,Object? projectileFamily = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,faction: null == faction ? _self.faction : faction // ignore: cast_nullable_to_non_nullable
as Faction,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,archetype: null == archetype ? _self.archetype : archetype // ignore: cast_nullable_to_non_nullable
as TowerArchetype,baseCost: null == baseCost ? _self.baseCost : baseCost // ignore: cast_nullable_to_non_nullable
as int,baseStats: null == baseStats ? _self.baseStats : baseStats // ignore: cast_nullable_to_non_nullable
as Map<String, double>,upgradeRoot: null == upgradeRoot ? _self.upgradeRoot : upgradeRoot // ignore: cast_nullable_to_non_nullable
as UpgradeNode,upgradeNodes: null == upgradeNodes ? _self.upgradeNodes : upgradeNodes // ignore: cast_nullable_to_non_nullable
as List<UpgradeNode>,placeholderColor: null == placeholderColor ? _self.placeholderColor : placeholderColor // ignore: cast_nullable_to_non_nullable
as String,defaultTargeting: null == defaultTargeting ? _self.defaultTargeting : defaultTargeting // ignore: cast_nullable_to_non_nullable
as String,projectileFamily: null == projectileFamily ? _self.projectileFamily : projectileFamily // ignore: cast_nullable_to_non_nullable
as ProjectileFamily,
  ));
}
/// Create a copy of TowerDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UpgradeNodeCopyWith<$Res> get upgradeRoot {
  
  return $UpgradeNodeCopyWith<$Res>(_self.upgradeRoot, (value) {
    return _then(_self.copyWith(upgradeRoot: value));
  });
}
}


/// Adds pattern-matching-related methods to [TowerDefinition].
extension TowerDefinitionPatterns on TowerDefinition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TowerDefinition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TowerDefinition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TowerDefinition value)  $default,){
final _that = this;
switch (_that) {
case _TowerDefinition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TowerDefinition value)?  $default,){
final _that = this;
switch (_that) {
case _TowerDefinition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  Faction faction,  String name,  TowerArchetype archetype,  int baseCost,  Map<String, double> baseStats,  UpgradeNode upgradeRoot,  List<UpgradeNode> upgradeNodes,  String placeholderColor,  String defaultTargeting,  ProjectileFamily projectileFamily)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TowerDefinition() when $default != null:
return $default(_that.id,_that.faction,_that.name,_that.archetype,_that.baseCost,_that.baseStats,_that.upgradeRoot,_that.upgradeNodes,_that.placeholderColor,_that.defaultTargeting,_that.projectileFamily);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  Faction faction,  String name,  TowerArchetype archetype,  int baseCost,  Map<String, double> baseStats,  UpgradeNode upgradeRoot,  List<UpgradeNode> upgradeNodes,  String placeholderColor,  String defaultTargeting,  ProjectileFamily projectileFamily)  $default,) {final _that = this;
switch (_that) {
case _TowerDefinition():
return $default(_that.id,_that.faction,_that.name,_that.archetype,_that.baseCost,_that.baseStats,_that.upgradeRoot,_that.upgradeNodes,_that.placeholderColor,_that.defaultTargeting,_that.projectileFamily);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  Faction faction,  String name,  TowerArchetype archetype,  int baseCost,  Map<String, double> baseStats,  UpgradeNode upgradeRoot,  List<UpgradeNode> upgradeNodes,  String placeholderColor,  String defaultTargeting,  ProjectileFamily projectileFamily)?  $default,) {final _that = this;
switch (_that) {
case _TowerDefinition() when $default != null:
return $default(_that.id,_that.faction,_that.name,_that.archetype,_that.baseCost,_that.baseStats,_that.upgradeRoot,_that.upgradeNodes,_that.placeholderColor,_that.defaultTargeting,_that.projectileFamily);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TowerDefinition implements TowerDefinition {
  const _TowerDefinition({required this.id, required this.faction, required this.name, required this.archetype, required this.baseCost, final  Map<String, double> baseStats = const <String, double>{}, required this.upgradeRoot, final  List<UpgradeNode> upgradeNodes = const <UpgradeNode>[], required this.placeholderColor, this.defaultTargeting = 'nearest', this.projectileFamily = ProjectileFamily.bullet}): _baseStats = baseStats,_upgradeNodes = upgradeNodes;
  factory _TowerDefinition.fromJson(Map<String, dynamic> json) => _$TowerDefinitionFromJson(json);

@override final  String id;
@override final  Faction faction;
@override final  String name;
@override final  TowerArchetype archetype;
@override final  int baseCost;
 final  Map<String, double> _baseStats;
@override@JsonKey() Map<String, double> get baseStats {
  if (_baseStats is EqualUnmodifiableMapView) return _baseStats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_baseStats);
}

@override final  UpgradeNode upgradeRoot;
 final  List<UpgradeNode> _upgradeNodes;
@override@JsonKey() List<UpgradeNode> get upgradeNodes {
  if (_upgradeNodes is EqualUnmodifiableListView) return _upgradeNodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_upgradeNodes);
}

@override final  String placeholderColor;
@override@JsonKey() final  String defaultTargeting;
@override@JsonKey() final  ProjectileFamily projectileFamily;

/// Create a copy of TowerDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TowerDefinitionCopyWith<_TowerDefinition> get copyWith => __$TowerDefinitionCopyWithImpl<_TowerDefinition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TowerDefinitionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TowerDefinition&&(identical(other.id, id) || other.id == id)&&(identical(other.faction, faction) || other.faction == faction)&&(identical(other.name, name) || other.name == name)&&(identical(other.archetype, archetype) || other.archetype == archetype)&&(identical(other.baseCost, baseCost) || other.baseCost == baseCost)&&const DeepCollectionEquality().equals(other._baseStats, _baseStats)&&(identical(other.upgradeRoot, upgradeRoot) || other.upgradeRoot == upgradeRoot)&&const DeepCollectionEquality().equals(other._upgradeNodes, _upgradeNodes)&&(identical(other.placeholderColor, placeholderColor) || other.placeholderColor == placeholderColor)&&(identical(other.defaultTargeting, defaultTargeting) || other.defaultTargeting == defaultTargeting)&&(identical(other.projectileFamily, projectileFamily) || other.projectileFamily == projectileFamily));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,faction,name,archetype,baseCost,const DeepCollectionEquality().hash(_baseStats),upgradeRoot,const DeepCollectionEquality().hash(_upgradeNodes),placeholderColor,defaultTargeting,projectileFamily);

@override
String toString() {
  return 'TowerDefinition(id: $id, faction: $faction, name: $name, archetype: $archetype, baseCost: $baseCost, baseStats: $baseStats, upgradeRoot: $upgradeRoot, upgradeNodes: $upgradeNodes, placeholderColor: $placeholderColor, defaultTargeting: $defaultTargeting, projectileFamily: $projectileFamily)';
}


}

/// @nodoc
abstract mixin class _$TowerDefinitionCopyWith<$Res> implements $TowerDefinitionCopyWith<$Res> {
  factory _$TowerDefinitionCopyWith(_TowerDefinition value, $Res Function(_TowerDefinition) _then) = __$TowerDefinitionCopyWithImpl;
@override @useResult
$Res call({
 String id, Faction faction, String name, TowerArchetype archetype, int baseCost, Map<String, double> baseStats, UpgradeNode upgradeRoot, List<UpgradeNode> upgradeNodes, String placeholderColor, String defaultTargeting, ProjectileFamily projectileFamily
});


@override $UpgradeNodeCopyWith<$Res> get upgradeRoot;

}
/// @nodoc
class __$TowerDefinitionCopyWithImpl<$Res>
    implements _$TowerDefinitionCopyWith<$Res> {
  __$TowerDefinitionCopyWithImpl(this._self, this._then);

  final _TowerDefinition _self;
  final $Res Function(_TowerDefinition) _then;

/// Create a copy of TowerDefinition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? faction = null,Object? name = null,Object? archetype = null,Object? baseCost = null,Object? baseStats = null,Object? upgradeRoot = null,Object? upgradeNodes = null,Object? placeholderColor = null,Object? defaultTargeting = null,Object? projectileFamily = null,}) {
  return _then(_TowerDefinition(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,faction: null == faction ? _self.faction : faction // ignore: cast_nullable_to_non_nullable
as Faction,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,archetype: null == archetype ? _self.archetype : archetype // ignore: cast_nullable_to_non_nullable
as TowerArchetype,baseCost: null == baseCost ? _self.baseCost : baseCost // ignore: cast_nullable_to_non_nullable
as int,baseStats: null == baseStats ? _self._baseStats : baseStats // ignore: cast_nullable_to_non_nullable
as Map<String, double>,upgradeRoot: null == upgradeRoot ? _self.upgradeRoot : upgradeRoot // ignore: cast_nullable_to_non_nullable
as UpgradeNode,upgradeNodes: null == upgradeNodes ? _self._upgradeNodes : upgradeNodes // ignore: cast_nullable_to_non_nullable
as List<UpgradeNode>,placeholderColor: null == placeholderColor ? _self.placeholderColor : placeholderColor // ignore: cast_nullable_to_non_nullable
as String,defaultTargeting: null == defaultTargeting ? _self.defaultTargeting : defaultTargeting // ignore: cast_nullable_to_non_nullable
as String,projectileFamily: null == projectileFamily ? _self.projectileFamily : projectileFamily // ignore: cast_nullable_to_non_nullable
as ProjectileFamily,
  ));
}

/// Create a copy of TowerDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UpgradeNodeCopyWith<$Res> get upgradeRoot {
  
  return $UpgradeNodeCopyWith<$Res>(_self.upgradeRoot, (value) {
    return _then(_self.copyWith(upgradeRoot: value));
  });
}
}

// dart format on
