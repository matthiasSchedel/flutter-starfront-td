// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mission.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GridCoord {

 int get col; int get row;
/// Create a copy of GridCoord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GridCoordCopyWith<GridCoord> get copyWith => _$GridCoordCopyWithImpl<GridCoord>(this as GridCoord, _$identity);

  /// Serializes this GridCoord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GridCoord&&(identical(other.col, col) || other.col == col)&&(identical(other.row, row) || other.row == row));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,col,row);

@override
String toString() {
  return 'GridCoord(col: $col, row: $row)';
}


}

/// @nodoc
abstract mixin class $GridCoordCopyWith<$Res>  {
  factory $GridCoordCopyWith(GridCoord value, $Res Function(GridCoord) _then) = _$GridCoordCopyWithImpl;
@useResult
$Res call({
 int col, int row
});




}
/// @nodoc
class _$GridCoordCopyWithImpl<$Res>
    implements $GridCoordCopyWith<$Res> {
  _$GridCoordCopyWithImpl(this._self, this._then);

  final GridCoord _self;
  final $Res Function(GridCoord) _then;

/// Create a copy of GridCoord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? col = null,Object? row = null,}) {
  return _then(_self.copyWith(
col: null == col ? _self.col : col // ignore: cast_nullable_to_non_nullable
as int,row: null == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [GridCoord].
extension GridCoordPatterns on GridCoord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GridCoord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GridCoord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GridCoord value)  $default,){
final _that = this;
switch (_that) {
case _GridCoord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GridCoord value)?  $default,){
final _that = this;
switch (_that) {
case _GridCoord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int col,  int row)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GridCoord() when $default != null:
return $default(_that.col,_that.row);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int col,  int row)  $default,) {final _that = this;
switch (_that) {
case _GridCoord():
return $default(_that.col,_that.row);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int col,  int row)?  $default,) {final _that = this;
switch (_that) {
case _GridCoord() when $default != null:
return $default(_that.col,_that.row);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GridCoord implements GridCoord {
  const _GridCoord({required this.col, required this.row});
  factory _GridCoord.fromJson(Map<String, dynamic> json) => _$GridCoordFromJson(json);

@override final  int col;
@override final  int row;

/// Create a copy of GridCoord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GridCoordCopyWith<_GridCoord> get copyWith => __$GridCoordCopyWithImpl<_GridCoord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GridCoordToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GridCoord&&(identical(other.col, col) || other.col == col)&&(identical(other.row, row) || other.row == row));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,col,row);

@override
String toString() {
  return 'GridCoord(col: $col, row: $row)';
}


}

/// @nodoc
abstract mixin class _$GridCoordCopyWith<$Res> implements $GridCoordCopyWith<$Res> {
  factory _$GridCoordCopyWith(_GridCoord value, $Res Function(_GridCoord) _then) = __$GridCoordCopyWithImpl;
@override @useResult
$Res call({
 int col, int row
});




}
/// @nodoc
class __$GridCoordCopyWithImpl<$Res>
    implements _$GridCoordCopyWith<$Res> {
  __$GridCoordCopyWithImpl(this._self, this._then);

  final _GridCoord _self;
  final $Res Function(_GridCoord) _then;

/// Create a copy of GridCoord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? col = null,Object? row = null,}) {
  return _then(_GridCoord(
col: null == col ? _self.col : col // ignore: cast_nullable_to_non_nullable
as int,row: null == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$DifficultyModifier {

 double get enemyHpMultiplier; double get enemySpeedMultiplier; double get goldMultiplier; double get techPointMultiplier;
/// Create a copy of DifficultyModifier
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DifficultyModifierCopyWith<DifficultyModifier> get copyWith => _$DifficultyModifierCopyWithImpl<DifficultyModifier>(this as DifficultyModifier, _$identity);

  /// Serializes this DifficultyModifier to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DifficultyModifier&&(identical(other.enemyHpMultiplier, enemyHpMultiplier) || other.enemyHpMultiplier == enemyHpMultiplier)&&(identical(other.enemySpeedMultiplier, enemySpeedMultiplier) || other.enemySpeedMultiplier == enemySpeedMultiplier)&&(identical(other.goldMultiplier, goldMultiplier) || other.goldMultiplier == goldMultiplier)&&(identical(other.techPointMultiplier, techPointMultiplier) || other.techPointMultiplier == techPointMultiplier));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,enemyHpMultiplier,enemySpeedMultiplier,goldMultiplier,techPointMultiplier);

@override
String toString() {
  return 'DifficultyModifier(enemyHpMultiplier: $enemyHpMultiplier, enemySpeedMultiplier: $enemySpeedMultiplier, goldMultiplier: $goldMultiplier, techPointMultiplier: $techPointMultiplier)';
}


}

/// @nodoc
abstract mixin class $DifficultyModifierCopyWith<$Res>  {
  factory $DifficultyModifierCopyWith(DifficultyModifier value, $Res Function(DifficultyModifier) _then) = _$DifficultyModifierCopyWithImpl;
@useResult
$Res call({
 double enemyHpMultiplier, double enemySpeedMultiplier, double goldMultiplier, double techPointMultiplier
});




}
/// @nodoc
class _$DifficultyModifierCopyWithImpl<$Res>
    implements $DifficultyModifierCopyWith<$Res> {
  _$DifficultyModifierCopyWithImpl(this._self, this._then);

  final DifficultyModifier _self;
  final $Res Function(DifficultyModifier) _then;

/// Create a copy of DifficultyModifier
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enemyHpMultiplier = null,Object? enemySpeedMultiplier = null,Object? goldMultiplier = null,Object? techPointMultiplier = null,}) {
  return _then(_self.copyWith(
enemyHpMultiplier: null == enemyHpMultiplier ? _self.enemyHpMultiplier : enemyHpMultiplier // ignore: cast_nullable_to_non_nullable
as double,enemySpeedMultiplier: null == enemySpeedMultiplier ? _self.enemySpeedMultiplier : enemySpeedMultiplier // ignore: cast_nullable_to_non_nullable
as double,goldMultiplier: null == goldMultiplier ? _self.goldMultiplier : goldMultiplier // ignore: cast_nullable_to_non_nullable
as double,techPointMultiplier: null == techPointMultiplier ? _self.techPointMultiplier : techPointMultiplier // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [DifficultyModifier].
extension DifficultyModifierPatterns on DifficultyModifier {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DifficultyModifier value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DifficultyModifier() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DifficultyModifier value)  $default,){
final _that = this;
switch (_that) {
case _DifficultyModifier():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DifficultyModifier value)?  $default,){
final _that = this;
switch (_that) {
case _DifficultyModifier() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double enemyHpMultiplier,  double enemySpeedMultiplier,  double goldMultiplier,  double techPointMultiplier)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DifficultyModifier() when $default != null:
return $default(_that.enemyHpMultiplier,_that.enemySpeedMultiplier,_that.goldMultiplier,_that.techPointMultiplier);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double enemyHpMultiplier,  double enemySpeedMultiplier,  double goldMultiplier,  double techPointMultiplier)  $default,) {final _that = this;
switch (_that) {
case _DifficultyModifier():
return $default(_that.enemyHpMultiplier,_that.enemySpeedMultiplier,_that.goldMultiplier,_that.techPointMultiplier);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double enemyHpMultiplier,  double enemySpeedMultiplier,  double goldMultiplier,  double techPointMultiplier)?  $default,) {final _that = this;
switch (_that) {
case _DifficultyModifier() when $default != null:
return $default(_that.enemyHpMultiplier,_that.enemySpeedMultiplier,_that.goldMultiplier,_that.techPointMultiplier);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DifficultyModifier implements DifficultyModifier {
  const _DifficultyModifier({required this.enemyHpMultiplier, required this.enemySpeedMultiplier, required this.goldMultiplier, required this.techPointMultiplier});
  factory _DifficultyModifier.fromJson(Map<String, dynamic> json) => _$DifficultyModifierFromJson(json);

@override final  double enemyHpMultiplier;
@override final  double enemySpeedMultiplier;
@override final  double goldMultiplier;
@override final  double techPointMultiplier;

/// Create a copy of DifficultyModifier
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DifficultyModifierCopyWith<_DifficultyModifier> get copyWith => __$DifficultyModifierCopyWithImpl<_DifficultyModifier>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DifficultyModifierToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DifficultyModifier&&(identical(other.enemyHpMultiplier, enemyHpMultiplier) || other.enemyHpMultiplier == enemyHpMultiplier)&&(identical(other.enemySpeedMultiplier, enemySpeedMultiplier) || other.enemySpeedMultiplier == enemySpeedMultiplier)&&(identical(other.goldMultiplier, goldMultiplier) || other.goldMultiplier == goldMultiplier)&&(identical(other.techPointMultiplier, techPointMultiplier) || other.techPointMultiplier == techPointMultiplier));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,enemyHpMultiplier,enemySpeedMultiplier,goldMultiplier,techPointMultiplier);

@override
String toString() {
  return 'DifficultyModifier(enemyHpMultiplier: $enemyHpMultiplier, enemySpeedMultiplier: $enemySpeedMultiplier, goldMultiplier: $goldMultiplier, techPointMultiplier: $techPointMultiplier)';
}


}

/// @nodoc
abstract mixin class _$DifficultyModifierCopyWith<$Res> implements $DifficultyModifierCopyWith<$Res> {
  factory _$DifficultyModifierCopyWith(_DifficultyModifier value, $Res Function(_DifficultyModifier) _then) = __$DifficultyModifierCopyWithImpl;
@override @useResult
$Res call({
 double enemyHpMultiplier, double enemySpeedMultiplier, double goldMultiplier, double techPointMultiplier
});




}
/// @nodoc
class __$DifficultyModifierCopyWithImpl<$Res>
    implements _$DifficultyModifierCopyWith<$Res> {
  __$DifficultyModifierCopyWithImpl(this._self, this._then);

  final _DifficultyModifier _self;
  final $Res Function(_DifficultyModifier) _then;

/// Create a copy of DifficultyModifier
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enemyHpMultiplier = null,Object? enemySpeedMultiplier = null,Object? goldMultiplier = null,Object? techPointMultiplier = null,}) {
  return _then(_DifficultyModifier(
enemyHpMultiplier: null == enemyHpMultiplier ? _self.enemyHpMultiplier : enemyHpMultiplier // ignore: cast_nullable_to_non_nullable
as double,enemySpeedMultiplier: null == enemySpeedMultiplier ? _self.enemySpeedMultiplier : enemySpeedMultiplier // ignore: cast_nullable_to_non_nullable
as double,goldMultiplier: null == goldMultiplier ? _self.goldMultiplier : goldMultiplier // ignore: cast_nullable_to_non_nullable
as double,techPointMultiplier: null == techPointMultiplier ? _self.techPointMultiplier : techPointMultiplier // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$Mission {

 String get id; String get name; String get briefingText; Faction get playerFaction; Faction get enemyFaction; int get gridCols; int get gridRows; List<List<GridCoord>> get paths; List<List<GridCoord>> get buildableZones; List<Wave> get waves; int get startingGold; int get startingLives; Map<Difficulty, DifficultyModifier> get difficulties;
/// Create a copy of Mission
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MissionCopyWith<Mission> get copyWith => _$MissionCopyWithImpl<Mission>(this as Mission, _$identity);

  /// Serializes this Mission to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Mission&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.briefingText, briefingText) || other.briefingText == briefingText)&&(identical(other.playerFaction, playerFaction) || other.playerFaction == playerFaction)&&(identical(other.enemyFaction, enemyFaction) || other.enemyFaction == enemyFaction)&&(identical(other.gridCols, gridCols) || other.gridCols == gridCols)&&(identical(other.gridRows, gridRows) || other.gridRows == gridRows)&&const DeepCollectionEquality().equals(other.paths, paths)&&const DeepCollectionEquality().equals(other.buildableZones, buildableZones)&&const DeepCollectionEquality().equals(other.waves, waves)&&(identical(other.startingGold, startingGold) || other.startingGold == startingGold)&&(identical(other.startingLives, startingLives) || other.startingLives == startingLives)&&const DeepCollectionEquality().equals(other.difficulties, difficulties));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,briefingText,playerFaction,enemyFaction,gridCols,gridRows,const DeepCollectionEquality().hash(paths),const DeepCollectionEquality().hash(buildableZones),const DeepCollectionEquality().hash(waves),startingGold,startingLives,const DeepCollectionEquality().hash(difficulties));

@override
String toString() {
  return 'Mission(id: $id, name: $name, briefingText: $briefingText, playerFaction: $playerFaction, enemyFaction: $enemyFaction, gridCols: $gridCols, gridRows: $gridRows, paths: $paths, buildableZones: $buildableZones, waves: $waves, startingGold: $startingGold, startingLives: $startingLives, difficulties: $difficulties)';
}


}

/// @nodoc
abstract mixin class $MissionCopyWith<$Res>  {
  factory $MissionCopyWith(Mission value, $Res Function(Mission) _then) = _$MissionCopyWithImpl;
@useResult
$Res call({
 String id, String name, String briefingText, Faction playerFaction, Faction enemyFaction, int gridCols, int gridRows, List<List<GridCoord>> paths, List<List<GridCoord>> buildableZones, List<Wave> waves, int startingGold, int startingLives, Map<Difficulty, DifficultyModifier> difficulties
});




}
/// @nodoc
class _$MissionCopyWithImpl<$Res>
    implements $MissionCopyWith<$Res> {
  _$MissionCopyWithImpl(this._self, this._then);

  final Mission _self;
  final $Res Function(Mission) _then;

/// Create a copy of Mission
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? briefingText = null,Object? playerFaction = null,Object? enemyFaction = null,Object? gridCols = null,Object? gridRows = null,Object? paths = null,Object? buildableZones = null,Object? waves = null,Object? startingGold = null,Object? startingLives = null,Object? difficulties = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,briefingText: null == briefingText ? _self.briefingText : briefingText // ignore: cast_nullable_to_non_nullable
as String,playerFaction: null == playerFaction ? _self.playerFaction : playerFaction // ignore: cast_nullable_to_non_nullable
as Faction,enemyFaction: null == enemyFaction ? _self.enemyFaction : enemyFaction // ignore: cast_nullable_to_non_nullable
as Faction,gridCols: null == gridCols ? _self.gridCols : gridCols // ignore: cast_nullable_to_non_nullable
as int,gridRows: null == gridRows ? _self.gridRows : gridRows // ignore: cast_nullable_to_non_nullable
as int,paths: null == paths ? _self.paths : paths // ignore: cast_nullable_to_non_nullable
as List<List<GridCoord>>,buildableZones: null == buildableZones ? _self.buildableZones : buildableZones // ignore: cast_nullable_to_non_nullable
as List<List<GridCoord>>,waves: null == waves ? _self.waves : waves // ignore: cast_nullable_to_non_nullable
as List<Wave>,startingGold: null == startingGold ? _self.startingGold : startingGold // ignore: cast_nullable_to_non_nullable
as int,startingLives: null == startingLives ? _self.startingLives : startingLives // ignore: cast_nullable_to_non_nullable
as int,difficulties: null == difficulties ? _self.difficulties : difficulties // ignore: cast_nullable_to_non_nullable
as Map<Difficulty, DifficultyModifier>,
  ));
}

}


/// Adds pattern-matching-related methods to [Mission].
extension MissionPatterns on Mission {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Mission value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Mission() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Mission value)  $default,){
final _that = this;
switch (_that) {
case _Mission():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Mission value)?  $default,){
final _that = this;
switch (_that) {
case _Mission() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String briefingText,  Faction playerFaction,  Faction enemyFaction,  int gridCols,  int gridRows,  List<List<GridCoord>> paths,  List<List<GridCoord>> buildableZones,  List<Wave> waves,  int startingGold,  int startingLives,  Map<Difficulty, DifficultyModifier> difficulties)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Mission() when $default != null:
return $default(_that.id,_that.name,_that.briefingText,_that.playerFaction,_that.enemyFaction,_that.gridCols,_that.gridRows,_that.paths,_that.buildableZones,_that.waves,_that.startingGold,_that.startingLives,_that.difficulties);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String briefingText,  Faction playerFaction,  Faction enemyFaction,  int gridCols,  int gridRows,  List<List<GridCoord>> paths,  List<List<GridCoord>> buildableZones,  List<Wave> waves,  int startingGold,  int startingLives,  Map<Difficulty, DifficultyModifier> difficulties)  $default,) {final _that = this;
switch (_that) {
case _Mission():
return $default(_that.id,_that.name,_that.briefingText,_that.playerFaction,_that.enemyFaction,_that.gridCols,_that.gridRows,_that.paths,_that.buildableZones,_that.waves,_that.startingGold,_that.startingLives,_that.difficulties);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String briefingText,  Faction playerFaction,  Faction enemyFaction,  int gridCols,  int gridRows,  List<List<GridCoord>> paths,  List<List<GridCoord>> buildableZones,  List<Wave> waves,  int startingGold,  int startingLives,  Map<Difficulty, DifficultyModifier> difficulties)?  $default,) {final _that = this;
switch (_that) {
case _Mission() when $default != null:
return $default(_that.id,_that.name,_that.briefingText,_that.playerFaction,_that.enemyFaction,_that.gridCols,_that.gridRows,_that.paths,_that.buildableZones,_that.waves,_that.startingGold,_that.startingLives,_that.difficulties);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Mission implements Mission {
  const _Mission({required this.id, required this.name, required this.briefingText, required this.playerFaction, required this.enemyFaction, required this.gridCols, required this.gridRows, required final  List<List<GridCoord>> paths, required final  List<List<GridCoord>> buildableZones, required final  List<Wave> waves, required this.startingGold, required this.startingLives, required final  Map<Difficulty, DifficultyModifier> difficulties}): _paths = paths,_buildableZones = buildableZones,_waves = waves,_difficulties = difficulties;
  factory _Mission.fromJson(Map<String, dynamic> json) => _$MissionFromJson(json);

@override final  String id;
@override final  String name;
@override final  String briefingText;
@override final  Faction playerFaction;
@override final  Faction enemyFaction;
@override final  int gridCols;
@override final  int gridRows;
 final  List<List<GridCoord>> _paths;
@override List<List<GridCoord>> get paths {
  if (_paths is EqualUnmodifiableListView) return _paths;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_paths);
}

 final  List<List<GridCoord>> _buildableZones;
@override List<List<GridCoord>> get buildableZones {
  if (_buildableZones is EqualUnmodifiableListView) return _buildableZones;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_buildableZones);
}

 final  List<Wave> _waves;
@override List<Wave> get waves {
  if (_waves is EqualUnmodifiableListView) return _waves;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_waves);
}

@override final  int startingGold;
@override final  int startingLives;
 final  Map<Difficulty, DifficultyModifier> _difficulties;
@override Map<Difficulty, DifficultyModifier> get difficulties {
  if (_difficulties is EqualUnmodifiableMapView) return _difficulties;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_difficulties);
}


/// Create a copy of Mission
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MissionCopyWith<_Mission> get copyWith => __$MissionCopyWithImpl<_Mission>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MissionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Mission&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.briefingText, briefingText) || other.briefingText == briefingText)&&(identical(other.playerFaction, playerFaction) || other.playerFaction == playerFaction)&&(identical(other.enemyFaction, enemyFaction) || other.enemyFaction == enemyFaction)&&(identical(other.gridCols, gridCols) || other.gridCols == gridCols)&&(identical(other.gridRows, gridRows) || other.gridRows == gridRows)&&const DeepCollectionEquality().equals(other._paths, _paths)&&const DeepCollectionEquality().equals(other._buildableZones, _buildableZones)&&const DeepCollectionEquality().equals(other._waves, _waves)&&(identical(other.startingGold, startingGold) || other.startingGold == startingGold)&&(identical(other.startingLives, startingLives) || other.startingLives == startingLives)&&const DeepCollectionEquality().equals(other._difficulties, _difficulties));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,briefingText,playerFaction,enemyFaction,gridCols,gridRows,const DeepCollectionEquality().hash(_paths),const DeepCollectionEquality().hash(_buildableZones),const DeepCollectionEquality().hash(_waves),startingGold,startingLives,const DeepCollectionEquality().hash(_difficulties));

@override
String toString() {
  return 'Mission(id: $id, name: $name, briefingText: $briefingText, playerFaction: $playerFaction, enemyFaction: $enemyFaction, gridCols: $gridCols, gridRows: $gridRows, paths: $paths, buildableZones: $buildableZones, waves: $waves, startingGold: $startingGold, startingLives: $startingLives, difficulties: $difficulties)';
}


}

/// @nodoc
abstract mixin class _$MissionCopyWith<$Res> implements $MissionCopyWith<$Res> {
  factory _$MissionCopyWith(_Mission value, $Res Function(_Mission) _then) = __$MissionCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String briefingText, Faction playerFaction, Faction enemyFaction, int gridCols, int gridRows, List<List<GridCoord>> paths, List<List<GridCoord>> buildableZones, List<Wave> waves, int startingGold, int startingLives, Map<Difficulty, DifficultyModifier> difficulties
});




}
/// @nodoc
class __$MissionCopyWithImpl<$Res>
    implements _$MissionCopyWith<$Res> {
  __$MissionCopyWithImpl(this._self, this._then);

  final _Mission _self;
  final $Res Function(_Mission) _then;

/// Create a copy of Mission
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? briefingText = null,Object? playerFaction = null,Object? enemyFaction = null,Object? gridCols = null,Object? gridRows = null,Object? paths = null,Object? buildableZones = null,Object? waves = null,Object? startingGold = null,Object? startingLives = null,Object? difficulties = null,}) {
  return _then(_Mission(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,briefingText: null == briefingText ? _self.briefingText : briefingText // ignore: cast_nullable_to_non_nullable
as String,playerFaction: null == playerFaction ? _self.playerFaction : playerFaction // ignore: cast_nullable_to_non_nullable
as Faction,enemyFaction: null == enemyFaction ? _self.enemyFaction : enemyFaction // ignore: cast_nullable_to_non_nullable
as Faction,gridCols: null == gridCols ? _self.gridCols : gridCols // ignore: cast_nullable_to_non_nullable
as int,gridRows: null == gridRows ? _self.gridRows : gridRows // ignore: cast_nullable_to_non_nullable
as int,paths: null == paths ? _self._paths : paths // ignore: cast_nullable_to_non_nullable
as List<List<GridCoord>>,buildableZones: null == buildableZones ? _self._buildableZones : buildableZones // ignore: cast_nullable_to_non_nullable
as List<List<GridCoord>>,waves: null == waves ? _self._waves : waves // ignore: cast_nullable_to_non_nullable
as List<Wave>,startingGold: null == startingGold ? _self.startingGold : startingGold // ignore: cast_nullable_to_non_nullable
as int,startingLives: null == startingLives ? _self.startingLives : startingLives // ignore: cast_nullable_to_non_nullable
as int,difficulties: null == difficulties ? _self._difficulties : difficulties // ignore: cast_nullable_to_non_nullable
as Map<Difficulty, DifficultyModifier>,
  ));
}


}

// dart format on
