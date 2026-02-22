// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upgrade_node.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpgradeNode {

 String get id; String get name; String get description; int get tier; int get goldCost; Map<String, double> get statModifiers; String? get specialMechanic; List<String> get childNodeIds; String? get parentNodeId; String? get spriteKey;
/// Create a copy of UpgradeNode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpgradeNodeCopyWith<UpgradeNode> get copyWith => _$UpgradeNodeCopyWithImpl<UpgradeNode>(this as UpgradeNode, _$identity);

  /// Serializes this UpgradeNode to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpgradeNode&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.goldCost, goldCost) || other.goldCost == goldCost)&&const DeepCollectionEquality().equals(other.statModifiers, statModifiers)&&(identical(other.specialMechanic, specialMechanic) || other.specialMechanic == specialMechanic)&&const DeepCollectionEquality().equals(other.childNodeIds, childNodeIds)&&(identical(other.parentNodeId, parentNodeId) || other.parentNodeId == parentNodeId)&&(identical(other.spriteKey, spriteKey) || other.spriteKey == spriteKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,tier,goldCost,const DeepCollectionEquality().hash(statModifiers),specialMechanic,const DeepCollectionEquality().hash(childNodeIds),parentNodeId,spriteKey);

@override
String toString() {
  return 'UpgradeNode(id: $id, name: $name, description: $description, tier: $tier, goldCost: $goldCost, statModifiers: $statModifiers, specialMechanic: $specialMechanic, childNodeIds: $childNodeIds, parentNodeId: $parentNodeId, spriteKey: $spriteKey)';
}


}

/// @nodoc
abstract mixin class $UpgradeNodeCopyWith<$Res>  {
  factory $UpgradeNodeCopyWith(UpgradeNode value, $Res Function(UpgradeNode) _then) = _$UpgradeNodeCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, int tier, int goldCost, Map<String, double> statModifiers, String? specialMechanic, List<String> childNodeIds, String? parentNodeId, String? spriteKey
});




}
/// @nodoc
class _$UpgradeNodeCopyWithImpl<$Res>
    implements $UpgradeNodeCopyWith<$Res> {
  _$UpgradeNodeCopyWithImpl(this._self, this._then);

  final UpgradeNode _self;
  final $Res Function(UpgradeNode) _then;

/// Create a copy of UpgradeNode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? tier = null,Object? goldCost = null,Object? statModifiers = null,Object? specialMechanic = freezed,Object? childNodeIds = null,Object? parentNodeId = freezed,Object? spriteKey = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int,goldCost: null == goldCost ? _self.goldCost : goldCost // ignore: cast_nullable_to_non_nullable
as int,statModifiers: null == statModifiers ? _self.statModifiers : statModifiers // ignore: cast_nullable_to_non_nullable
as Map<String, double>,specialMechanic: freezed == specialMechanic ? _self.specialMechanic : specialMechanic // ignore: cast_nullable_to_non_nullable
as String?,childNodeIds: null == childNodeIds ? _self.childNodeIds : childNodeIds // ignore: cast_nullable_to_non_nullable
as List<String>,parentNodeId: freezed == parentNodeId ? _self.parentNodeId : parentNodeId // ignore: cast_nullable_to_non_nullable
as String?,spriteKey: freezed == spriteKey ? _self.spriteKey : spriteKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UpgradeNode].
extension UpgradeNodePatterns on UpgradeNode {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpgradeNode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpgradeNode() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpgradeNode value)  $default,){
final _that = this;
switch (_that) {
case _UpgradeNode():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpgradeNode value)?  $default,){
final _that = this;
switch (_that) {
case _UpgradeNode() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  int tier,  int goldCost,  Map<String, double> statModifiers,  String? specialMechanic,  List<String> childNodeIds,  String? parentNodeId,  String? spriteKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpgradeNode() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.tier,_that.goldCost,_that.statModifiers,_that.specialMechanic,_that.childNodeIds,_that.parentNodeId,_that.spriteKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  int tier,  int goldCost,  Map<String, double> statModifiers,  String? specialMechanic,  List<String> childNodeIds,  String? parentNodeId,  String? spriteKey)  $default,) {final _that = this;
switch (_that) {
case _UpgradeNode():
return $default(_that.id,_that.name,_that.description,_that.tier,_that.goldCost,_that.statModifiers,_that.specialMechanic,_that.childNodeIds,_that.parentNodeId,_that.spriteKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  int tier,  int goldCost,  Map<String, double> statModifiers,  String? specialMechanic,  List<String> childNodeIds,  String? parentNodeId,  String? spriteKey)?  $default,) {final _that = this;
switch (_that) {
case _UpgradeNode() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.tier,_that.goldCost,_that.statModifiers,_that.specialMechanic,_that.childNodeIds,_that.parentNodeId,_that.spriteKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpgradeNode implements UpgradeNode {
  const _UpgradeNode({required this.id, required this.name, required this.description, required this.tier, required this.goldCost, final  Map<String, double> statModifiers = const <String, double>{}, this.specialMechanic, final  List<String> childNodeIds = const <String>[], this.parentNodeId, this.spriteKey}): _statModifiers = statModifiers,_childNodeIds = childNodeIds;
  factory _UpgradeNode.fromJson(Map<String, dynamic> json) => _$UpgradeNodeFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override final  int tier;
@override final  int goldCost;
 final  Map<String, double> _statModifiers;
@override@JsonKey() Map<String, double> get statModifiers {
  if (_statModifiers is EqualUnmodifiableMapView) return _statModifiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_statModifiers);
}

@override final  String? specialMechanic;
 final  List<String> _childNodeIds;
@override@JsonKey() List<String> get childNodeIds {
  if (_childNodeIds is EqualUnmodifiableListView) return _childNodeIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_childNodeIds);
}

@override final  String? parentNodeId;
@override final  String? spriteKey;

/// Create a copy of UpgradeNode
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpgradeNodeCopyWith<_UpgradeNode> get copyWith => __$UpgradeNodeCopyWithImpl<_UpgradeNode>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpgradeNodeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpgradeNode&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.goldCost, goldCost) || other.goldCost == goldCost)&&const DeepCollectionEquality().equals(other._statModifiers, _statModifiers)&&(identical(other.specialMechanic, specialMechanic) || other.specialMechanic == specialMechanic)&&const DeepCollectionEquality().equals(other._childNodeIds, _childNodeIds)&&(identical(other.parentNodeId, parentNodeId) || other.parentNodeId == parentNodeId)&&(identical(other.spriteKey, spriteKey) || other.spriteKey == spriteKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,tier,goldCost,const DeepCollectionEquality().hash(_statModifiers),specialMechanic,const DeepCollectionEquality().hash(_childNodeIds),parentNodeId,spriteKey);

@override
String toString() {
  return 'UpgradeNode(id: $id, name: $name, description: $description, tier: $tier, goldCost: $goldCost, statModifiers: $statModifiers, specialMechanic: $specialMechanic, childNodeIds: $childNodeIds, parentNodeId: $parentNodeId, spriteKey: $spriteKey)';
}


}

/// @nodoc
abstract mixin class _$UpgradeNodeCopyWith<$Res> implements $UpgradeNodeCopyWith<$Res> {
  factory _$UpgradeNodeCopyWith(_UpgradeNode value, $Res Function(_UpgradeNode) _then) = __$UpgradeNodeCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, int tier, int goldCost, Map<String, double> statModifiers, String? specialMechanic, List<String> childNodeIds, String? parentNodeId, String? spriteKey
});




}
/// @nodoc
class __$UpgradeNodeCopyWithImpl<$Res>
    implements _$UpgradeNodeCopyWith<$Res> {
  __$UpgradeNodeCopyWithImpl(this._self, this._then);

  final _UpgradeNode _self;
  final $Res Function(_UpgradeNode) _then;

/// Create a copy of UpgradeNode
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? tier = null,Object? goldCost = null,Object? statModifiers = null,Object? specialMechanic = freezed,Object? childNodeIds = null,Object? parentNodeId = freezed,Object? spriteKey = freezed,}) {
  return _then(_UpgradeNode(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int,goldCost: null == goldCost ? _self.goldCost : goldCost // ignore: cast_nullable_to_non_nullable
as int,statModifiers: null == statModifiers ? _self._statModifiers : statModifiers // ignore: cast_nullable_to_non_nullable
as Map<String, double>,specialMechanic: freezed == specialMechanic ? _self.specialMechanic : specialMechanic // ignore: cast_nullable_to_non_nullable
as String?,childNodeIds: null == childNodeIds ? _self._childNodeIds : childNodeIds // ignore: cast_nullable_to_non_nullable
as List<String>,parentNodeId: freezed == parentNodeId ? _self.parentNodeId : parentNodeId // ignore: cast_nullable_to_non_nullable
as String?,spriteKey: freezed == spriteKey ? _self.spriteKey : spriteKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
