// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'player_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MissionProgress {

 bool get unlocked; int get bestStars; Map<String, int> get bestStarsPerDifficulty; int get bestScore;
/// Create a copy of MissionProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MissionProgressCopyWith<MissionProgress> get copyWith => _$MissionProgressCopyWithImpl<MissionProgress>(this as MissionProgress, _$identity);

  /// Serializes this MissionProgress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MissionProgress&&(identical(other.unlocked, unlocked) || other.unlocked == unlocked)&&(identical(other.bestStars, bestStars) || other.bestStars == bestStars)&&const DeepCollectionEquality().equals(other.bestStarsPerDifficulty, bestStarsPerDifficulty)&&(identical(other.bestScore, bestScore) || other.bestScore == bestScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,unlocked,bestStars,const DeepCollectionEquality().hash(bestStarsPerDifficulty),bestScore);

@override
String toString() {
  return 'MissionProgress(unlocked: $unlocked, bestStars: $bestStars, bestStarsPerDifficulty: $bestStarsPerDifficulty, bestScore: $bestScore)';
}


}

/// @nodoc
abstract mixin class $MissionProgressCopyWith<$Res>  {
  factory $MissionProgressCopyWith(MissionProgress value, $Res Function(MissionProgress) _then) = _$MissionProgressCopyWithImpl;
@useResult
$Res call({
 bool unlocked, int bestStars, Map<String, int> bestStarsPerDifficulty, int bestScore
});




}
/// @nodoc
class _$MissionProgressCopyWithImpl<$Res>
    implements $MissionProgressCopyWith<$Res> {
  _$MissionProgressCopyWithImpl(this._self, this._then);

  final MissionProgress _self;
  final $Res Function(MissionProgress) _then;

/// Create a copy of MissionProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? unlocked = null,Object? bestStars = null,Object? bestStarsPerDifficulty = null,Object? bestScore = null,}) {
  return _then(_self.copyWith(
unlocked: null == unlocked ? _self.unlocked : unlocked // ignore: cast_nullable_to_non_nullable
as bool,bestStars: null == bestStars ? _self.bestStars : bestStars // ignore: cast_nullable_to_non_nullable
as int,bestStarsPerDifficulty: null == bestStarsPerDifficulty ? _self.bestStarsPerDifficulty : bestStarsPerDifficulty // ignore: cast_nullable_to_non_nullable
as Map<String, int>,bestScore: null == bestScore ? _self.bestScore : bestScore // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MissionProgress].
extension MissionProgressPatterns on MissionProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MissionProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MissionProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MissionProgress value)  $default,){
final _that = this;
switch (_that) {
case _MissionProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MissionProgress value)?  $default,){
final _that = this;
switch (_that) {
case _MissionProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool unlocked,  int bestStars,  Map<String, int> bestStarsPerDifficulty,  int bestScore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MissionProgress() when $default != null:
return $default(_that.unlocked,_that.bestStars,_that.bestStarsPerDifficulty,_that.bestScore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool unlocked,  int bestStars,  Map<String, int> bestStarsPerDifficulty,  int bestScore)  $default,) {final _that = this;
switch (_that) {
case _MissionProgress():
return $default(_that.unlocked,_that.bestStars,_that.bestStarsPerDifficulty,_that.bestScore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool unlocked,  int bestStars,  Map<String, int> bestStarsPerDifficulty,  int bestScore)?  $default,) {final _that = this;
switch (_that) {
case _MissionProgress() when $default != null:
return $default(_that.unlocked,_that.bestStars,_that.bestStarsPerDifficulty,_that.bestScore);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MissionProgress implements MissionProgress {
  const _MissionProgress({required this.unlocked, required this.bestStars, final  Map<String, int> bestStarsPerDifficulty = const <String, int>{}, this.bestScore = 0}): _bestStarsPerDifficulty = bestStarsPerDifficulty;
  factory _MissionProgress.fromJson(Map<String, dynamic> json) => _$MissionProgressFromJson(json);

@override final  bool unlocked;
@override final  int bestStars;
 final  Map<String, int> _bestStarsPerDifficulty;
@override@JsonKey() Map<String, int> get bestStarsPerDifficulty {
  if (_bestStarsPerDifficulty is EqualUnmodifiableMapView) return _bestStarsPerDifficulty;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_bestStarsPerDifficulty);
}

@override@JsonKey() final  int bestScore;

/// Create a copy of MissionProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MissionProgressCopyWith<_MissionProgress> get copyWith => __$MissionProgressCopyWithImpl<_MissionProgress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MissionProgressToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MissionProgress&&(identical(other.unlocked, unlocked) || other.unlocked == unlocked)&&(identical(other.bestStars, bestStars) || other.bestStars == bestStars)&&const DeepCollectionEquality().equals(other._bestStarsPerDifficulty, _bestStarsPerDifficulty)&&(identical(other.bestScore, bestScore) || other.bestScore == bestScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,unlocked,bestStars,const DeepCollectionEquality().hash(_bestStarsPerDifficulty),bestScore);

@override
String toString() {
  return 'MissionProgress(unlocked: $unlocked, bestStars: $bestStars, bestStarsPerDifficulty: $bestStarsPerDifficulty, bestScore: $bestScore)';
}


}

/// @nodoc
abstract mixin class _$MissionProgressCopyWith<$Res> implements $MissionProgressCopyWith<$Res> {
  factory _$MissionProgressCopyWith(_MissionProgress value, $Res Function(_MissionProgress) _then) = __$MissionProgressCopyWithImpl;
@override @useResult
$Res call({
 bool unlocked, int bestStars, Map<String, int> bestStarsPerDifficulty, int bestScore
});




}
/// @nodoc
class __$MissionProgressCopyWithImpl<$Res>
    implements _$MissionProgressCopyWith<$Res> {
  __$MissionProgressCopyWithImpl(this._self, this._then);

  final _MissionProgress _self;
  final $Res Function(_MissionProgress) _then;

/// Create a copy of MissionProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? unlocked = null,Object? bestStars = null,Object? bestStarsPerDifficulty = null,Object? bestScore = null,}) {
  return _then(_MissionProgress(
unlocked: null == unlocked ? _self.unlocked : unlocked // ignore: cast_nullable_to_non_nullable
as bool,bestStars: null == bestStars ? _self.bestStars : bestStars // ignore: cast_nullable_to_non_nullable
as int,bestStarsPerDifficulty: null == bestStarsPerDifficulty ? _self._bestStarsPerDifficulty : bestStarsPerDifficulty // ignore: cast_nullable_to_non_nullable
as Map<String, int>,bestScore: null == bestScore ? _self.bestScore : bestScore // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$PlayerProfile {

 int get techPoints; Faction get selectedFaction; Difficulty get selectedDifficulty; Map<String, MissionProgress> get missionProgress; Map<String, int> get labUpgrades; Map<String, String> get towerBranchChoices;
/// Create a copy of PlayerProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlayerProfileCopyWith<PlayerProfile> get copyWith => _$PlayerProfileCopyWithImpl<PlayerProfile>(this as PlayerProfile, _$identity);

  /// Serializes this PlayerProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayerProfile&&(identical(other.techPoints, techPoints) || other.techPoints == techPoints)&&(identical(other.selectedFaction, selectedFaction) || other.selectedFaction == selectedFaction)&&(identical(other.selectedDifficulty, selectedDifficulty) || other.selectedDifficulty == selectedDifficulty)&&const DeepCollectionEquality().equals(other.missionProgress, missionProgress)&&const DeepCollectionEquality().equals(other.labUpgrades, labUpgrades)&&const DeepCollectionEquality().equals(other.towerBranchChoices, towerBranchChoices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,techPoints,selectedFaction,selectedDifficulty,const DeepCollectionEquality().hash(missionProgress),const DeepCollectionEquality().hash(labUpgrades),const DeepCollectionEquality().hash(towerBranchChoices));

@override
String toString() {
  return 'PlayerProfile(techPoints: $techPoints, selectedFaction: $selectedFaction, selectedDifficulty: $selectedDifficulty, missionProgress: $missionProgress, labUpgrades: $labUpgrades, towerBranchChoices: $towerBranchChoices)';
}


}

/// @nodoc
abstract mixin class $PlayerProfileCopyWith<$Res>  {
  factory $PlayerProfileCopyWith(PlayerProfile value, $Res Function(PlayerProfile) _then) = _$PlayerProfileCopyWithImpl;
@useResult
$Res call({
 int techPoints, Faction selectedFaction, Difficulty selectedDifficulty, Map<String, MissionProgress> missionProgress, Map<String, int> labUpgrades, Map<String, String> towerBranchChoices
});




}
/// @nodoc
class _$PlayerProfileCopyWithImpl<$Res>
    implements $PlayerProfileCopyWith<$Res> {
  _$PlayerProfileCopyWithImpl(this._self, this._then);

  final PlayerProfile _self;
  final $Res Function(PlayerProfile) _then;

/// Create a copy of PlayerProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? techPoints = null,Object? selectedFaction = null,Object? selectedDifficulty = null,Object? missionProgress = null,Object? labUpgrades = null,Object? towerBranchChoices = null,}) {
  return _then(_self.copyWith(
techPoints: null == techPoints ? _self.techPoints : techPoints // ignore: cast_nullable_to_non_nullable
as int,selectedFaction: null == selectedFaction ? _self.selectedFaction : selectedFaction // ignore: cast_nullable_to_non_nullable
as Faction,selectedDifficulty: null == selectedDifficulty ? _self.selectedDifficulty : selectedDifficulty // ignore: cast_nullable_to_non_nullable
as Difficulty,missionProgress: null == missionProgress ? _self.missionProgress : missionProgress // ignore: cast_nullable_to_non_nullable
as Map<String, MissionProgress>,labUpgrades: null == labUpgrades ? _self.labUpgrades : labUpgrades // ignore: cast_nullable_to_non_nullable
as Map<String, int>,towerBranchChoices: null == towerBranchChoices ? _self.towerBranchChoices : towerBranchChoices // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [PlayerProfile].
extension PlayerProfilePatterns on PlayerProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlayerProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlayerProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlayerProfile value)  $default,){
final _that = this;
switch (_that) {
case _PlayerProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlayerProfile value)?  $default,){
final _that = this;
switch (_that) {
case _PlayerProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int techPoints,  Faction selectedFaction,  Difficulty selectedDifficulty,  Map<String, MissionProgress> missionProgress,  Map<String, int> labUpgrades,  Map<String, String> towerBranchChoices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlayerProfile() when $default != null:
return $default(_that.techPoints,_that.selectedFaction,_that.selectedDifficulty,_that.missionProgress,_that.labUpgrades,_that.towerBranchChoices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int techPoints,  Faction selectedFaction,  Difficulty selectedDifficulty,  Map<String, MissionProgress> missionProgress,  Map<String, int> labUpgrades,  Map<String, String> towerBranchChoices)  $default,) {final _that = this;
switch (_that) {
case _PlayerProfile():
return $default(_that.techPoints,_that.selectedFaction,_that.selectedDifficulty,_that.missionProgress,_that.labUpgrades,_that.towerBranchChoices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int techPoints,  Faction selectedFaction,  Difficulty selectedDifficulty,  Map<String, MissionProgress> missionProgress,  Map<String, int> labUpgrades,  Map<String, String> towerBranchChoices)?  $default,) {final _that = this;
switch (_that) {
case _PlayerProfile() when $default != null:
return $default(_that.techPoints,_that.selectedFaction,_that.selectedDifficulty,_that.missionProgress,_that.labUpgrades,_that.towerBranchChoices);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlayerProfile implements PlayerProfile {
  const _PlayerProfile({required this.techPoints, required this.selectedFaction, this.selectedDifficulty = Difficulty.normal, final  Map<String, MissionProgress> missionProgress = const <String, MissionProgress>{}, final  Map<String, int> labUpgrades = const <String, int>{}, final  Map<String, String> towerBranchChoices = const <String, String>{}}): _missionProgress = missionProgress,_labUpgrades = labUpgrades,_towerBranchChoices = towerBranchChoices;
  factory _PlayerProfile.fromJson(Map<String, dynamic> json) => _$PlayerProfileFromJson(json);

@override final  int techPoints;
@override final  Faction selectedFaction;
@override@JsonKey() final  Difficulty selectedDifficulty;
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

 final  Map<String, String> _towerBranchChoices;
@override@JsonKey() Map<String, String> get towerBranchChoices {
  if (_towerBranchChoices is EqualUnmodifiableMapView) return _towerBranchChoices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_towerBranchChoices);
}


/// Create a copy of PlayerProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayerProfileCopyWith<_PlayerProfile> get copyWith => __$PlayerProfileCopyWithImpl<_PlayerProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlayerProfileToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayerProfile&&(identical(other.techPoints, techPoints) || other.techPoints == techPoints)&&(identical(other.selectedFaction, selectedFaction) || other.selectedFaction == selectedFaction)&&(identical(other.selectedDifficulty, selectedDifficulty) || other.selectedDifficulty == selectedDifficulty)&&const DeepCollectionEquality().equals(other._missionProgress, _missionProgress)&&const DeepCollectionEquality().equals(other._labUpgrades, _labUpgrades)&&const DeepCollectionEquality().equals(other._towerBranchChoices, _towerBranchChoices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,techPoints,selectedFaction,selectedDifficulty,const DeepCollectionEquality().hash(_missionProgress),const DeepCollectionEquality().hash(_labUpgrades),const DeepCollectionEquality().hash(_towerBranchChoices));

@override
String toString() {
  return 'PlayerProfile(techPoints: $techPoints, selectedFaction: $selectedFaction, selectedDifficulty: $selectedDifficulty, missionProgress: $missionProgress, labUpgrades: $labUpgrades, towerBranchChoices: $towerBranchChoices)';
}


}

/// @nodoc
abstract mixin class _$PlayerProfileCopyWith<$Res> implements $PlayerProfileCopyWith<$Res> {
  factory _$PlayerProfileCopyWith(_PlayerProfile value, $Res Function(_PlayerProfile) _then) = __$PlayerProfileCopyWithImpl;
@override @useResult
$Res call({
 int techPoints, Faction selectedFaction, Difficulty selectedDifficulty, Map<String, MissionProgress> missionProgress, Map<String, int> labUpgrades, Map<String, String> towerBranchChoices
});




}
/// @nodoc
class __$PlayerProfileCopyWithImpl<$Res>
    implements _$PlayerProfileCopyWith<$Res> {
  __$PlayerProfileCopyWithImpl(this._self, this._then);

  final _PlayerProfile _self;
  final $Res Function(_PlayerProfile) _then;

/// Create a copy of PlayerProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? techPoints = null,Object? selectedFaction = null,Object? selectedDifficulty = null,Object? missionProgress = null,Object? labUpgrades = null,Object? towerBranchChoices = null,}) {
  return _then(_PlayerProfile(
techPoints: null == techPoints ? _self.techPoints : techPoints // ignore: cast_nullable_to_non_nullable
as int,selectedFaction: null == selectedFaction ? _self.selectedFaction : selectedFaction // ignore: cast_nullable_to_non_nullable
as Faction,selectedDifficulty: null == selectedDifficulty ? _self.selectedDifficulty : selectedDifficulty // ignore: cast_nullable_to_non_nullable
as Difficulty,missionProgress: null == missionProgress ? _self._missionProgress : missionProgress // ignore: cast_nullable_to_non_nullable
as Map<String, MissionProgress>,labUpgrades: null == labUpgrades ? _self._labUpgrades : labUpgrades // ignore: cast_nullable_to_non_nullable
as Map<String, int>,towerBranchChoices: null == towerBranchChoices ? _self._towerBranchChoices : towerBranchChoices // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

// dart format on
