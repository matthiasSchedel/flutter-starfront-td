// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upgrade_lab_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UpgradeLabEvent {

 String get upgradeId; int get tier;
/// Create a copy of UpgradeLabEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpgradeLabEventCopyWith<UpgradeLabEvent> get copyWith => _$UpgradeLabEventCopyWithImpl<UpgradeLabEvent>(this as UpgradeLabEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpgradeLabEvent&&(identical(other.upgradeId, upgradeId) || other.upgradeId == upgradeId)&&(identical(other.tier, tier) || other.tier == tier));
}


@override
int get hashCode => Object.hash(runtimeType,upgradeId,tier);

@override
String toString() {
  return 'UpgradeLabEvent(upgradeId: $upgradeId, tier: $tier)';
}


}

/// @nodoc
abstract mixin class $UpgradeLabEventCopyWith<$Res>  {
  factory $UpgradeLabEventCopyWith(UpgradeLabEvent value, $Res Function(UpgradeLabEvent) _then) = _$UpgradeLabEventCopyWithImpl;
@useResult
$Res call({
 String upgradeId, int tier
});




}
/// @nodoc
class _$UpgradeLabEventCopyWithImpl<$Res>
    implements $UpgradeLabEventCopyWith<$Res> {
  _$UpgradeLabEventCopyWithImpl(this._self, this._then);

  final UpgradeLabEvent _self;
  final $Res Function(UpgradeLabEvent) _then;

/// Create a copy of UpgradeLabEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? upgradeId = null,Object? tier = null,}) {
  return _then(_self.copyWith(
upgradeId: null == upgradeId ? _self.upgradeId : upgradeId // ignore: cast_nullable_to_non_nullable
as String,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [UpgradeLabEvent].
extension UpgradeLabEventPatterns on UpgradeLabEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Purchase value)?  purchase,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Purchase() when purchase != null:
return purchase(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Purchase value)  purchase,}){
final _that = this;
switch (_that) {
case _Purchase():
return purchase(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Purchase value)?  purchase,}){
final _that = this;
switch (_that) {
case _Purchase() when purchase != null:
return purchase(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String upgradeId,  int tier)?  purchase,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Purchase() when purchase != null:
return purchase(_that.upgradeId,_that.tier);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String upgradeId,  int tier)  purchase,}) {final _that = this;
switch (_that) {
case _Purchase():
return purchase(_that.upgradeId,_that.tier);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String upgradeId,  int tier)?  purchase,}) {final _that = this;
switch (_that) {
case _Purchase() when purchase != null:
return purchase(_that.upgradeId,_that.tier);case _:
  return null;

}
}

}

/// @nodoc


class _Purchase implements UpgradeLabEvent {
  const _Purchase({required this.upgradeId, required this.tier});
  

@override final  String upgradeId;
@override final  int tier;

/// Create a copy of UpgradeLabEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PurchaseCopyWith<_Purchase> get copyWith => __$PurchaseCopyWithImpl<_Purchase>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Purchase&&(identical(other.upgradeId, upgradeId) || other.upgradeId == upgradeId)&&(identical(other.tier, tier) || other.tier == tier));
}


@override
int get hashCode => Object.hash(runtimeType,upgradeId,tier);

@override
String toString() {
  return 'UpgradeLabEvent.purchase(upgradeId: $upgradeId, tier: $tier)';
}


}

/// @nodoc
abstract mixin class _$PurchaseCopyWith<$Res> implements $UpgradeLabEventCopyWith<$Res> {
  factory _$PurchaseCopyWith(_Purchase value, $Res Function(_Purchase) _then) = __$PurchaseCopyWithImpl;
@override @useResult
$Res call({
 String upgradeId, int tier
});




}
/// @nodoc
class __$PurchaseCopyWithImpl<$Res>
    implements _$PurchaseCopyWith<$Res> {
  __$PurchaseCopyWithImpl(this._self, this._then);

  final _Purchase _self;
  final $Res Function(_Purchase) _then;

/// Create a copy of UpgradeLabEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? upgradeId = null,Object? tier = null,}) {
  return _then(_Purchase(
upgradeId: null == upgradeId ? _self.upgradeId : upgradeId // ignore: cast_nullable_to_non_nullable
as String,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$UpgradeLabState {

 Map<String, int> get tiers;
/// Create a copy of UpgradeLabState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpgradeLabStateCopyWith<UpgradeLabState> get copyWith => _$UpgradeLabStateCopyWithImpl<UpgradeLabState>(this as UpgradeLabState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpgradeLabState&&const DeepCollectionEquality().equals(other.tiers, tiers));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(tiers));

@override
String toString() {
  return 'UpgradeLabState(tiers: $tiers)';
}


}

/// @nodoc
abstract mixin class $UpgradeLabStateCopyWith<$Res>  {
  factory $UpgradeLabStateCopyWith(UpgradeLabState value, $Res Function(UpgradeLabState) _then) = _$UpgradeLabStateCopyWithImpl;
@useResult
$Res call({
 Map<String, int> tiers
});




}
/// @nodoc
class _$UpgradeLabStateCopyWithImpl<$Res>
    implements $UpgradeLabStateCopyWith<$Res> {
  _$UpgradeLabStateCopyWithImpl(this._self, this._then);

  final UpgradeLabState _self;
  final $Res Function(UpgradeLabState) _then;

/// Create a copy of UpgradeLabState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tiers = null,}) {
  return _then(_self.copyWith(
tiers: null == tiers ? _self.tiers : tiers // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}

}


/// Adds pattern-matching-related methods to [UpgradeLabState].
extension UpgradeLabStatePatterns on UpgradeLabState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpgradeLabState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpgradeLabState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpgradeLabState value)  $default,){
final _that = this;
switch (_that) {
case _UpgradeLabState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpgradeLabState value)?  $default,){
final _that = this;
switch (_that) {
case _UpgradeLabState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, int> tiers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpgradeLabState() when $default != null:
return $default(_that.tiers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, int> tiers)  $default,) {final _that = this;
switch (_that) {
case _UpgradeLabState():
return $default(_that.tiers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, int> tiers)?  $default,) {final _that = this;
switch (_that) {
case _UpgradeLabState() when $default != null:
return $default(_that.tiers);case _:
  return null;

}
}

}

/// @nodoc


class _UpgradeLabState implements UpgradeLabState {
  const _UpgradeLabState({final  Map<String, int> tiers = const <String, int>{}}): _tiers = tiers;
  

 final  Map<String, int> _tiers;
@override@JsonKey() Map<String, int> get tiers {
  if (_tiers is EqualUnmodifiableMapView) return _tiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_tiers);
}


/// Create a copy of UpgradeLabState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpgradeLabStateCopyWith<_UpgradeLabState> get copyWith => __$UpgradeLabStateCopyWithImpl<_UpgradeLabState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpgradeLabState&&const DeepCollectionEquality().equals(other._tiers, _tiers));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_tiers));

@override
String toString() {
  return 'UpgradeLabState(tiers: $tiers)';
}


}

/// @nodoc
abstract mixin class _$UpgradeLabStateCopyWith<$Res> implements $UpgradeLabStateCopyWith<$Res> {
  factory _$UpgradeLabStateCopyWith(_UpgradeLabState value, $Res Function(_UpgradeLabState) _then) = __$UpgradeLabStateCopyWithImpl;
@override @useResult
$Res call({
 Map<String, int> tiers
});




}
/// @nodoc
class __$UpgradeLabStateCopyWithImpl<$Res>
    implements _$UpgradeLabStateCopyWith<$Res> {
  __$UpgradeLabStateCopyWithImpl(this._self, this._then);

  final _UpgradeLabState _self;
  final $Res Function(_UpgradeLabState) _then;

/// Create a copy of UpgradeLabState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tiers = null,}) {
  return _then(_UpgradeLabState(
tiers: null == tiers ? _self._tiers : tiers // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}


}

// dart format on
