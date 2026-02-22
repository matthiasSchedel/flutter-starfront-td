// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileEvent()';
}


}

/// @nodoc
class $ProfileEventCopyWith<$Res>  {
$ProfileEventCopyWith(ProfileEvent _, $Res Function(ProfileEvent) __);
}


/// Adds pattern-matching-related methods to [ProfileEvent].
extension ProfileEventPatterns on ProfileEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _SelectFaction value)?  selectFaction,TResult Function( _AddTechPoints value)?  addTechPoints,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SelectFaction() when selectFaction != null:
return selectFaction(_that);case _AddTechPoints() when addTechPoints != null:
return addTechPoints(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _SelectFaction value)  selectFaction,required TResult Function( _AddTechPoints value)  addTechPoints,}){
final _that = this;
switch (_that) {
case _SelectFaction():
return selectFaction(_that);case _AddTechPoints():
return addTechPoints(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _SelectFaction value)?  selectFaction,TResult? Function( _AddTechPoints value)?  addTechPoints,}){
final _that = this;
switch (_that) {
case _SelectFaction() when selectFaction != null:
return selectFaction(_that);case _AddTechPoints() when addTechPoints != null:
return addTechPoints(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Faction faction)?  selectFaction,TResult Function( int amount)?  addTechPoints,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SelectFaction() when selectFaction != null:
return selectFaction(_that.faction);case _AddTechPoints() when addTechPoints != null:
return addTechPoints(_that.amount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Faction faction)  selectFaction,required TResult Function( int amount)  addTechPoints,}) {final _that = this;
switch (_that) {
case _SelectFaction():
return selectFaction(_that.faction);case _AddTechPoints():
return addTechPoints(_that.amount);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Faction faction)?  selectFaction,TResult? Function( int amount)?  addTechPoints,}) {final _that = this;
switch (_that) {
case _SelectFaction() when selectFaction != null:
return selectFaction(_that.faction);case _AddTechPoints() when addTechPoints != null:
return addTechPoints(_that.amount);case _:
  return null;

}
}

}

/// @nodoc


class _SelectFaction implements ProfileEvent {
  const _SelectFaction(this.faction);
  

 final  Faction faction;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SelectFactionCopyWith<_SelectFaction> get copyWith => __$SelectFactionCopyWithImpl<_SelectFaction>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SelectFaction&&(identical(other.faction, faction) || other.faction == faction));
}


@override
int get hashCode => Object.hash(runtimeType,faction);

@override
String toString() {
  return 'ProfileEvent.selectFaction(faction: $faction)';
}


}

/// @nodoc
abstract mixin class _$SelectFactionCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$SelectFactionCopyWith(_SelectFaction value, $Res Function(_SelectFaction) _then) = __$SelectFactionCopyWithImpl;
@useResult
$Res call({
 Faction faction
});




}
/// @nodoc
class __$SelectFactionCopyWithImpl<$Res>
    implements _$SelectFactionCopyWith<$Res> {
  __$SelectFactionCopyWithImpl(this._self, this._then);

  final _SelectFaction _self;
  final $Res Function(_SelectFaction) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? faction = null,}) {
  return _then(_SelectFaction(
null == faction ? _self.faction : faction // ignore: cast_nullable_to_non_nullable
as Faction,
  ));
}


}

/// @nodoc


class _AddTechPoints implements ProfileEvent {
  const _AddTechPoints(this.amount);
  

 final  int amount;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddTechPointsCopyWith<_AddTechPoints> get copyWith => __$AddTechPointsCopyWithImpl<_AddTechPoints>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddTechPoints&&(identical(other.amount, amount) || other.amount == amount));
}


@override
int get hashCode => Object.hash(runtimeType,amount);

@override
String toString() {
  return 'ProfileEvent.addTechPoints(amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$AddTechPointsCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$AddTechPointsCopyWith(_AddTechPoints value, $Res Function(_AddTechPoints) _then) = __$AddTechPointsCopyWithImpl;
@useResult
$Res call({
 int amount
});




}
/// @nodoc
class __$AddTechPointsCopyWithImpl<$Res>
    implements _$AddTechPointsCopyWith<$Res> {
  __$AddTechPointsCopyWithImpl(this._self, this._then);

  final _AddTechPoints _self;
  final $Res Function(_AddTechPoints) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? amount = null,}) {
  return _then(_AddTechPoints(
null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$ProfileState {

 Faction get selectedFaction; int get techPoints;
/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileStateCopyWith<ProfileState> get copyWith => _$ProfileStateCopyWithImpl<ProfileState>(this as ProfileState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileState&&(identical(other.selectedFaction, selectedFaction) || other.selectedFaction == selectedFaction)&&(identical(other.techPoints, techPoints) || other.techPoints == techPoints));
}


@override
int get hashCode => Object.hash(runtimeType,selectedFaction,techPoints);

@override
String toString() {
  return 'ProfileState(selectedFaction: $selectedFaction, techPoints: $techPoints)';
}


}

/// @nodoc
abstract mixin class $ProfileStateCopyWith<$Res>  {
  factory $ProfileStateCopyWith(ProfileState value, $Res Function(ProfileState) _then) = _$ProfileStateCopyWithImpl;
@useResult
$Res call({
 Faction selectedFaction, int techPoints
});




}
/// @nodoc
class _$ProfileStateCopyWithImpl<$Res>
    implements $ProfileStateCopyWith<$Res> {
  _$ProfileStateCopyWithImpl(this._self, this._then);

  final ProfileState _self;
  final $Res Function(ProfileState) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedFaction = null,Object? techPoints = null,}) {
  return _then(_self.copyWith(
selectedFaction: null == selectedFaction ? _self.selectedFaction : selectedFaction // ignore: cast_nullable_to_non_nullable
as Faction,techPoints: null == techPoints ? _self.techPoints : techPoints // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileState].
extension ProfileStatePatterns on ProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileState value)  $default,){
final _that = this;
switch (_that) {
case _ProfileState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileState value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Faction selectedFaction,  int techPoints)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
return $default(_that.selectedFaction,_that.techPoints);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Faction selectedFaction,  int techPoints)  $default,) {final _that = this;
switch (_that) {
case _ProfileState():
return $default(_that.selectedFaction,_that.techPoints);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Faction selectedFaction,  int techPoints)?  $default,) {final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
return $default(_that.selectedFaction,_that.techPoints);case _:
  return null;

}
}

}

/// @nodoc


class _ProfileState implements ProfileState {
  const _ProfileState({required this.selectedFaction, required this.techPoints});
  

@override final  Faction selectedFaction;
@override final  int techPoints;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileStateCopyWith<_ProfileState> get copyWith => __$ProfileStateCopyWithImpl<_ProfileState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileState&&(identical(other.selectedFaction, selectedFaction) || other.selectedFaction == selectedFaction)&&(identical(other.techPoints, techPoints) || other.techPoints == techPoints));
}


@override
int get hashCode => Object.hash(runtimeType,selectedFaction,techPoints);

@override
String toString() {
  return 'ProfileState(selectedFaction: $selectedFaction, techPoints: $techPoints)';
}


}

/// @nodoc
abstract mixin class _$ProfileStateCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory _$ProfileStateCopyWith(_ProfileState value, $Res Function(_ProfileState) _then) = __$ProfileStateCopyWithImpl;
@override @useResult
$Res call({
 Faction selectedFaction, int techPoints
});




}
/// @nodoc
class __$ProfileStateCopyWithImpl<$Res>
    implements _$ProfileStateCopyWith<$Res> {
  __$ProfileStateCopyWithImpl(this._self, this._then);

  final _ProfileState _self;
  final $Res Function(_ProfileState) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedFaction = null,Object? techPoints = null,}) {
  return _then(_ProfileState(
selectedFaction: null == selectedFaction ? _self.selectedFaction : selectedFaction // ignore: cast_nullable_to_non_nullable
as Faction,techPoints: null == techPoints ? _self.techPoints : techPoints // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
