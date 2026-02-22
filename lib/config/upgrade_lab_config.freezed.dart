// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upgrade_lab_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LabUpgrade {

 String get id; String get category; String get name; List<int> get costs; List<double> get values;
/// Create a copy of LabUpgrade
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LabUpgradeCopyWith<LabUpgrade> get copyWith => _$LabUpgradeCopyWithImpl<LabUpgrade>(this as LabUpgrade, _$identity);

  /// Serializes this LabUpgrade to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LabUpgrade&&(identical(other.id, id) || other.id == id)&&(identical(other.category, category) || other.category == category)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.costs, costs)&&const DeepCollectionEquality().equals(other.values, values));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,category,name,const DeepCollectionEquality().hash(costs),const DeepCollectionEquality().hash(values));

@override
String toString() {
  return 'LabUpgrade(id: $id, category: $category, name: $name, costs: $costs, values: $values)';
}


}

/// @nodoc
abstract mixin class $LabUpgradeCopyWith<$Res>  {
  factory $LabUpgradeCopyWith(LabUpgrade value, $Res Function(LabUpgrade) _then) = _$LabUpgradeCopyWithImpl;
@useResult
$Res call({
 String id, String category, String name, List<int> costs, List<double> values
});




}
/// @nodoc
class _$LabUpgradeCopyWithImpl<$Res>
    implements $LabUpgradeCopyWith<$Res> {
  _$LabUpgradeCopyWithImpl(this._self, this._then);

  final LabUpgrade _self;
  final $Res Function(LabUpgrade) _then;

/// Create a copy of LabUpgrade
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? category = null,Object? name = null,Object? costs = null,Object? values = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,costs: null == costs ? _self.costs : costs // ignore: cast_nullable_to_non_nullable
as List<int>,values: null == values ? _self.values : values // ignore: cast_nullable_to_non_nullable
as List<double>,
  ));
}

}


/// Adds pattern-matching-related methods to [LabUpgrade].
extension LabUpgradePatterns on LabUpgrade {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LabUpgrade value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LabUpgrade() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LabUpgrade value)  $default,){
final _that = this;
switch (_that) {
case _LabUpgrade():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LabUpgrade value)?  $default,){
final _that = this;
switch (_that) {
case _LabUpgrade() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String category,  String name,  List<int> costs,  List<double> values)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LabUpgrade() when $default != null:
return $default(_that.id,_that.category,_that.name,_that.costs,_that.values);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String category,  String name,  List<int> costs,  List<double> values)  $default,) {final _that = this;
switch (_that) {
case _LabUpgrade():
return $default(_that.id,_that.category,_that.name,_that.costs,_that.values);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String category,  String name,  List<int> costs,  List<double> values)?  $default,) {final _that = this;
switch (_that) {
case _LabUpgrade() when $default != null:
return $default(_that.id,_that.category,_that.name,_that.costs,_that.values);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LabUpgrade implements LabUpgrade {
  const _LabUpgrade({required this.id, required this.category, required this.name, required final  List<int> costs, required final  List<double> values}): _costs = costs,_values = values;
  factory _LabUpgrade.fromJson(Map<String, dynamic> json) => _$LabUpgradeFromJson(json);

@override final  String id;
@override final  String category;
@override final  String name;
 final  List<int> _costs;
@override List<int> get costs {
  if (_costs is EqualUnmodifiableListView) return _costs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_costs);
}

 final  List<double> _values;
@override List<double> get values {
  if (_values is EqualUnmodifiableListView) return _values;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_values);
}


/// Create a copy of LabUpgrade
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LabUpgradeCopyWith<_LabUpgrade> get copyWith => __$LabUpgradeCopyWithImpl<_LabUpgrade>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LabUpgradeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LabUpgrade&&(identical(other.id, id) || other.id == id)&&(identical(other.category, category) || other.category == category)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other._costs, _costs)&&const DeepCollectionEquality().equals(other._values, _values));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,category,name,const DeepCollectionEquality().hash(_costs),const DeepCollectionEquality().hash(_values));

@override
String toString() {
  return 'LabUpgrade(id: $id, category: $category, name: $name, costs: $costs, values: $values)';
}


}

/// @nodoc
abstract mixin class _$LabUpgradeCopyWith<$Res> implements $LabUpgradeCopyWith<$Res> {
  factory _$LabUpgradeCopyWith(_LabUpgrade value, $Res Function(_LabUpgrade) _then) = __$LabUpgradeCopyWithImpl;
@override @useResult
$Res call({
 String id, String category, String name, List<int> costs, List<double> values
});




}
/// @nodoc
class __$LabUpgradeCopyWithImpl<$Res>
    implements _$LabUpgradeCopyWith<$Res> {
  __$LabUpgradeCopyWithImpl(this._self, this._then);

  final _LabUpgrade _self;
  final $Res Function(_LabUpgrade) _then;

/// Create a copy of LabUpgrade
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? category = null,Object? name = null,Object? costs = null,Object? values = null,}) {
  return _then(_LabUpgrade(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,costs: null == costs ? _self._costs : costs // ignore: cast_nullable_to_non_nullable
as List<int>,values: null == values ? _self._values : values // ignore: cast_nullable_to_non_nullable
as List<double>,
  ));
}


}

// dart format on
