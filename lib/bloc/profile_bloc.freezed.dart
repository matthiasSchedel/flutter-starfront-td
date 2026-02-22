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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Hydrate value)?  hydrate,TResult Function( _SelectFaction value)?  selectFaction,TResult Function( _SetDifficulty value)?  setDifficulty,TResult Function( _AddTechPoints value)?  addTechPoints,TResult Function( _CompleteMission value)?  completeMission,TResult Function( _PurchaseLabUpgrade value)?  purchaseLabUpgrade,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Hydrate() when hydrate != null:
return hydrate(_that);case _SelectFaction() when selectFaction != null:
return selectFaction(_that);case _SetDifficulty() when setDifficulty != null:
return setDifficulty(_that);case _AddTechPoints() when addTechPoints != null:
return addTechPoints(_that);case _CompleteMission() when completeMission != null:
return completeMission(_that);case _PurchaseLabUpgrade() when purchaseLabUpgrade != null:
return purchaseLabUpgrade(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Hydrate value)  hydrate,required TResult Function( _SelectFaction value)  selectFaction,required TResult Function( _SetDifficulty value)  setDifficulty,required TResult Function( _AddTechPoints value)  addTechPoints,required TResult Function( _CompleteMission value)  completeMission,required TResult Function( _PurchaseLabUpgrade value)  purchaseLabUpgrade,}){
final _that = this;
switch (_that) {
case _Hydrate():
return hydrate(_that);case _SelectFaction():
return selectFaction(_that);case _SetDifficulty():
return setDifficulty(_that);case _AddTechPoints():
return addTechPoints(_that);case _CompleteMission():
return completeMission(_that);case _PurchaseLabUpgrade():
return purchaseLabUpgrade(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Hydrate value)?  hydrate,TResult? Function( _SelectFaction value)?  selectFaction,TResult? Function( _SetDifficulty value)?  setDifficulty,TResult? Function( _AddTechPoints value)?  addTechPoints,TResult? Function( _CompleteMission value)?  completeMission,TResult? Function( _PurchaseLabUpgrade value)?  purchaseLabUpgrade,}){
final _that = this;
switch (_that) {
case _Hydrate() when hydrate != null:
return hydrate(_that);case _SelectFaction() when selectFaction != null:
return selectFaction(_that);case _SetDifficulty() when setDifficulty != null:
return setDifficulty(_that);case _AddTechPoints() when addTechPoints != null:
return addTechPoints(_that);case _CompleteMission() when completeMission != null:
return completeMission(_that);case _PurchaseLabUpgrade() when purchaseLabUpgrade != null:
return purchaseLabUpgrade(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  hydrate,TResult Function( Faction faction)?  selectFaction,TResult Function( Difficulty difficulty)?  setDifficulty,TResult Function( int amount)?  addTechPoints,TResult Function( String missionId,  int stars,  Difficulty difficulty,  int techPointsEarned)?  completeMission,TResult Function( String upgradeId,  int cost,  int nextTier)?  purchaseLabUpgrade,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Hydrate() when hydrate != null:
return hydrate();case _SelectFaction() when selectFaction != null:
return selectFaction(_that.faction);case _SetDifficulty() when setDifficulty != null:
return setDifficulty(_that.difficulty);case _AddTechPoints() when addTechPoints != null:
return addTechPoints(_that.amount);case _CompleteMission() when completeMission != null:
return completeMission(_that.missionId,_that.stars,_that.difficulty,_that.techPointsEarned);case _PurchaseLabUpgrade() when purchaseLabUpgrade != null:
return purchaseLabUpgrade(_that.upgradeId,_that.cost,_that.nextTier);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  hydrate,required TResult Function( Faction faction)  selectFaction,required TResult Function( Difficulty difficulty)  setDifficulty,required TResult Function( int amount)  addTechPoints,required TResult Function( String missionId,  int stars,  Difficulty difficulty,  int techPointsEarned)  completeMission,required TResult Function( String upgradeId,  int cost,  int nextTier)  purchaseLabUpgrade,}) {final _that = this;
switch (_that) {
case _Hydrate():
return hydrate();case _SelectFaction():
return selectFaction(_that.faction);case _SetDifficulty():
return setDifficulty(_that.difficulty);case _AddTechPoints():
return addTechPoints(_that.amount);case _CompleteMission():
return completeMission(_that.missionId,_that.stars,_that.difficulty,_that.techPointsEarned);case _PurchaseLabUpgrade():
return purchaseLabUpgrade(_that.upgradeId,_that.cost,_that.nextTier);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  hydrate,TResult? Function( Faction faction)?  selectFaction,TResult? Function( Difficulty difficulty)?  setDifficulty,TResult? Function( int amount)?  addTechPoints,TResult? Function( String missionId,  int stars,  Difficulty difficulty,  int techPointsEarned)?  completeMission,TResult? Function( String upgradeId,  int cost,  int nextTier)?  purchaseLabUpgrade,}) {final _that = this;
switch (_that) {
case _Hydrate() when hydrate != null:
return hydrate();case _SelectFaction() when selectFaction != null:
return selectFaction(_that.faction);case _SetDifficulty() when setDifficulty != null:
return setDifficulty(_that.difficulty);case _AddTechPoints() when addTechPoints != null:
return addTechPoints(_that.amount);case _CompleteMission() when completeMission != null:
return completeMission(_that.missionId,_that.stars,_that.difficulty,_that.techPointsEarned);case _PurchaseLabUpgrade() when purchaseLabUpgrade != null:
return purchaseLabUpgrade(_that.upgradeId,_that.cost,_that.nextTier);case _:
  return null;

}
}

}

/// @nodoc


class _Hydrate implements ProfileEvent {
  const _Hydrate();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Hydrate);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileEvent.hydrate()';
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


class _SetDifficulty implements ProfileEvent {
  const _SetDifficulty(this.difficulty);
  

 final  Difficulty difficulty;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetDifficultyCopyWith<_SetDifficulty> get copyWith => __$SetDifficultyCopyWithImpl<_SetDifficulty>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetDifficulty&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty));
}


@override
int get hashCode => Object.hash(runtimeType,difficulty);

@override
String toString() {
  return 'ProfileEvent.setDifficulty(difficulty: $difficulty)';
}


}

/// @nodoc
abstract mixin class _$SetDifficultyCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$SetDifficultyCopyWith(_SetDifficulty value, $Res Function(_SetDifficulty) _then) = __$SetDifficultyCopyWithImpl;
@useResult
$Res call({
 Difficulty difficulty
});




}
/// @nodoc
class __$SetDifficultyCopyWithImpl<$Res>
    implements _$SetDifficultyCopyWith<$Res> {
  __$SetDifficultyCopyWithImpl(this._self, this._then);

  final _SetDifficulty _self;
  final $Res Function(_SetDifficulty) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? difficulty = null,}) {
  return _then(_SetDifficulty(
null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as Difficulty,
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


class _CompleteMission implements ProfileEvent {
  const _CompleteMission({required this.missionId, required this.stars, required this.difficulty, required this.techPointsEarned});
  

 final  String missionId;
 final  int stars;
 final  Difficulty difficulty;
 final  int techPointsEarned;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompleteMissionCopyWith<_CompleteMission> get copyWith => __$CompleteMissionCopyWithImpl<_CompleteMission>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompleteMission&&(identical(other.missionId, missionId) || other.missionId == missionId)&&(identical(other.stars, stars) || other.stars == stars)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.techPointsEarned, techPointsEarned) || other.techPointsEarned == techPointsEarned));
}


@override
int get hashCode => Object.hash(runtimeType,missionId,stars,difficulty,techPointsEarned);

@override
String toString() {
  return 'ProfileEvent.completeMission(missionId: $missionId, stars: $stars, difficulty: $difficulty, techPointsEarned: $techPointsEarned)';
}


}

/// @nodoc
abstract mixin class _$CompleteMissionCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$CompleteMissionCopyWith(_CompleteMission value, $Res Function(_CompleteMission) _then) = __$CompleteMissionCopyWithImpl;
@useResult
$Res call({
 String missionId, int stars, Difficulty difficulty, int techPointsEarned
});




}
/// @nodoc
class __$CompleteMissionCopyWithImpl<$Res>
    implements _$CompleteMissionCopyWith<$Res> {
  __$CompleteMissionCopyWithImpl(this._self, this._then);

  final _CompleteMission _self;
  final $Res Function(_CompleteMission) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? missionId = null,Object? stars = null,Object? difficulty = null,Object? techPointsEarned = null,}) {
  return _then(_CompleteMission(
missionId: null == missionId ? _self.missionId : missionId // ignore: cast_nullable_to_non_nullable
as String,stars: null == stars ? _self.stars : stars // ignore: cast_nullable_to_non_nullable
as int,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as Difficulty,techPointsEarned: null == techPointsEarned ? _self.techPointsEarned : techPointsEarned // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _PurchaseLabUpgrade implements ProfileEvent {
  const _PurchaseLabUpgrade({required this.upgradeId, required this.cost, required this.nextTier});
  

 final  String upgradeId;
 final  int cost;
 final  int nextTier;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PurchaseLabUpgradeCopyWith<_PurchaseLabUpgrade> get copyWith => __$PurchaseLabUpgradeCopyWithImpl<_PurchaseLabUpgrade>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PurchaseLabUpgrade&&(identical(other.upgradeId, upgradeId) || other.upgradeId == upgradeId)&&(identical(other.cost, cost) || other.cost == cost)&&(identical(other.nextTier, nextTier) || other.nextTier == nextTier));
}


@override
int get hashCode => Object.hash(runtimeType,upgradeId,cost,nextTier);

@override
String toString() {
  return 'ProfileEvent.purchaseLabUpgrade(upgradeId: $upgradeId, cost: $cost, nextTier: $nextTier)';
}


}

/// @nodoc
abstract mixin class _$PurchaseLabUpgradeCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$PurchaseLabUpgradeCopyWith(_PurchaseLabUpgrade value, $Res Function(_PurchaseLabUpgrade) _then) = __$PurchaseLabUpgradeCopyWithImpl;
@useResult
$Res call({
 String upgradeId, int cost, int nextTier
});




}
/// @nodoc
class __$PurchaseLabUpgradeCopyWithImpl<$Res>
    implements _$PurchaseLabUpgradeCopyWith<$Res> {
  __$PurchaseLabUpgradeCopyWithImpl(this._self, this._then);

  final _PurchaseLabUpgrade _self;
  final $Res Function(_PurchaseLabUpgrade) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? upgradeId = null,Object? cost = null,Object? nextTier = null,}) {
  return _then(_PurchaseLabUpgrade(
upgradeId: null == upgradeId ? _self.upgradeId : upgradeId // ignore: cast_nullable_to_non_nullable
as String,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as int,nextTier: null == nextTier ? _self.nextTier : nextTier // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$ProfileState {

 Faction get selectedFaction; Difficulty get selectedDifficulty; int get techPoints; bool get hydrated; Map<String, MissionProgress> get missionProgress; Map<String, int> get labUpgrades;
/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileStateCopyWith<ProfileState> get copyWith => _$ProfileStateCopyWithImpl<ProfileState>(this as ProfileState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileState&&(identical(other.selectedFaction, selectedFaction) || other.selectedFaction == selectedFaction)&&(identical(other.selectedDifficulty, selectedDifficulty) || other.selectedDifficulty == selectedDifficulty)&&(identical(other.techPoints, techPoints) || other.techPoints == techPoints)&&(identical(other.hydrated, hydrated) || other.hydrated == hydrated)&&const DeepCollectionEquality().equals(other.missionProgress, missionProgress)&&const DeepCollectionEquality().equals(other.labUpgrades, labUpgrades));
}


@override
int get hashCode => Object.hash(runtimeType,selectedFaction,selectedDifficulty,techPoints,hydrated,const DeepCollectionEquality().hash(missionProgress),const DeepCollectionEquality().hash(labUpgrades));

@override
String toString() {
  return 'ProfileState(selectedFaction: $selectedFaction, selectedDifficulty: $selectedDifficulty, techPoints: $techPoints, hydrated: $hydrated, missionProgress: $missionProgress, labUpgrades: $labUpgrades)';
}


}

/// @nodoc
abstract mixin class $ProfileStateCopyWith<$Res>  {
  factory $ProfileStateCopyWith(ProfileState value, $Res Function(ProfileState) _then) = _$ProfileStateCopyWithImpl;
@useResult
$Res call({
 Faction selectedFaction, Difficulty selectedDifficulty, int techPoints, bool hydrated, Map<String, MissionProgress> missionProgress, Map<String, int> labUpgrades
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
@pragma('vm:prefer-inline') @override $Res call({Object? selectedFaction = null,Object? selectedDifficulty = null,Object? techPoints = null,Object? hydrated = null,Object? missionProgress = null,Object? labUpgrades = null,}) {
  return _then(_self.copyWith(
selectedFaction: null == selectedFaction ? _self.selectedFaction : selectedFaction // ignore: cast_nullable_to_non_nullable
as Faction,selectedDifficulty: null == selectedDifficulty ? _self.selectedDifficulty : selectedDifficulty // ignore: cast_nullable_to_non_nullable
as Difficulty,techPoints: null == techPoints ? _self.techPoints : techPoints // ignore: cast_nullable_to_non_nullable
as int,hydrated: null == hydrated ? _self.hydrated : hydrated // ignore: cast_nullable_to_non_nullable
as bool,missionProgress: null == missionProgress ? _self.missionProgress : missionProgress // ignore: cast_nullable_to_non_nullable
as Map<String, MissionProgress>,labUpgrades: null == labUpgrades ? _self.labUpgrades : labUpgrades // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Faction selectedFaction,  Difficulty selectedDifficulty,  int techPoints,  bool hydrated,  Map<String, MissionProgress> missionProgress,  Map<String, int> labUpgrades)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
return $default(_that.selectedFaction,_that.selectedDifficulty,_that.techPoints,_that.hydrated,_that.missionProgress,_that.labUpgrades);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Faction selectedFaction,  Difficulty selectedDifficulty,  int techPoints,  bool hydrated,  Map<String, MissionProgress> missionProgress,  Map<String, int> labUpgrades)  $default,) {final _that = this;
switch (_that) {
case _ProfileState():
return $default(_that.selectedFaction,_that.selectedDifficulty,_that.techPoints,_that.hydrated,_that.missionProgress,_that.labUpgrades);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Faction selectedFaction,  Difficulty selectedDifficulty,  int techPoints,  bool hydrated,  Map<String, MissionProgress> missionProgress,  Map<String, int> labUpgrades)?  $default,) {final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
return $default(_that.selectedFaction,_that.selectedDifficulty,_that.techPoints,_that.hydrated,_that.missionProgress,_that.labUpgrades);case _:
  return null;

}
}

}

/// @nodoc


class _ProfileState implements ProfileState {
  const _ProfileState({required this.selectedFaction, required this.selectedDifficulty, required this.techPoints, required this.hydrated, final  Map<String, MissionProgress> missionProgress = const <String, MissionProgress>{}, final  Map<String, int> labUpgrades = const <String, int>{}}): _missionProgress = missionProgress,_labUpgrades = labUpgrades;
  

@override final  Faction selectedFaction;
@override final  Difficulty selectedDifficulty;
@override final  int techPoints;
@override final  bool hydrated;
 final  Map<String, MissionProgress> _missionProgress;
@override@JsonKey() Map<String, MissionProgress> get missionProgress {
  if (_missionProgress is EqualUnmodifiableMapView) return _missionProgress;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_missionProgress);
}

 final  Map<String, int> _labUpgrades;
@override@JsonKey() Map<String, int> get labUpgrades {
  if (_labUpgrades is EqualUnmodifiableMapView) return _labUpgrades;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_labUpgrades);
}


/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileStateCopyWith<_ProfileState> get copyWith => __$ProfileStateCopyWithImpl<_ProfileState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileState&&(identical(other.selectedFaction, selectedFaction) || other.selectedFaction == selectedFaction)&&(identical(other.selectedDifficulty, selectedDifficulty) || other.selectedDifficulty == selectedDifficulty)&&(identical(other.techPoints, techPoints) || other.techPoints == techPoints)&&(identical(other.hydrated, hydrated) || other.hydrated == hydrated)&&const DeepCollectionEquality().equals(other._missionProgress, _missionProgress)&&const DeepCollectionEquality().equals(other._labUpgrades, _labUpgrades));
}


@override
int get hashCode => Object.hash(runtimeType,selectedFaction,selectedDifficulty,techPoints,hydrated,const DeepCollectionEquality().hash(_missionProgress),const DeepCollectionEquality().hash(_labUpgrades));

@override
String toString() {
  return 'ProfileState(selectedFaction: $selectedFaction, selectedDifficulty: $selectedDifficulty, techPoints: $techPoints, hydrated: $hydrated, missionProgress: $missionProgress, labUpgrades: $labUpgrades)';
}


}

/// @nodoc
abstract mixin class _$ProfileStateCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory _$ProfileStateCopyWith(_ProfileState value, $Res Function(_ProfileState) _then) = __$ProfileStateCopyWithImpl;
@override @useResult
$Res call({
 Faction selectedFaction, Difficulty selectedDifficulty, int techPoints, bool hydrated, Map<String, MissionProgress> missionProgress, Map<String, int> labUpgrades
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
@override @pragma('vm:prefer-inline') $Res call({Object? selectedFaction = null,Object? selectedDifficulty = null,Object? techPoints = null,Object? hydrated = null,Object? missionProgress = null,Object? labUpgrades = null,}) {
  return _then(_ProfileState(
selectedFaction: null == selectedFaction ? _self.selectedFaction : selectedFaction // ignore: cast_nullable_to_non_nullable
as Faction,selectedDifficulty: null == selectedDifficulty ? _self.selectedDifficulty : selectedDifficulty // ignore: cast_nullable_to_non_nullable
as Difficulty,techPoints: null == techPoints ? _self.techPoints : techPoints // ignore: cast_nullable_to_non_nullable
as int,hydrated: null == hydrated ? _self.hydrated : hydrated // ignore: cast_nullable_to_non_nullable
as bool,missionProgress: null == missionProgress ? _self._missionProgress : missionProgress // ignore: cast_nullable_to_non_nullable
as Map<String, MissionProgress>,labUpgrades: null == labUpgrades ? _self._labUpgrades : labUpgrades // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}


}

// dart format on
