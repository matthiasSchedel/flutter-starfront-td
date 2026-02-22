// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_hud_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GameHudEvent {

 int get gold; int get lives; int get wave; String? get message;
/// Create a copy of GameHudEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameHudEventCopyWith<GameHudEvent> get copyWith => _$GameHudEventCopyWithImpl<GameHudEvent>(this as GameHudEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameHudEvent&&(identical(other.gold, gold) || other.gold == gold)&&(identical(other.lives, lives) || other.lives == lives)&&(identical(other.wave, wave) || other.wave == wave)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,gold,lives,wave,message);

@override
String toString() {
  return 'GameHudEvent(gold: $gold, lives: $lives, wave: $wave, message: $message)';
}


}

/// @nodoc
abstract mixin class $GameHudEventCopyWith<$Res>  {
  factory $GameHudEventCopyWith(GameHudEvent value, $Res Function(GameHudEvent) _then) = _$GameHudEventCopyWithImpl;
@useResult
$Res call({
 int gold, int lives, int wave, String? message
});




}
/// @nodoc
class _$GameHudEventCopyWithImpl<$Res>
    implements $GameHudEventCopyWith<$Res> {
  _$GameHudEventCopyWithImpl(this._self, this._then);

  final GameHudEvent _self;
  final $Res Function(GameHudEvent) _then;

/// Create a copy of GameHudEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gold = null,Object? lives = null,Object? wave = null,Object? message = freezed,}) {
  return _then(_self.copyWith(
gold: null == gold ? _self.gold : gold // ignore: cast_nullable_to_non_nullable
as int,lives: null == lives ? _self.lives : lives // ignore: cast_nullable_to_non_nullable
as int,wave: null == wave ? _self.wave : wave // ignore: cast_nullable_to_non_nullable
as int,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GameHudEvent].
extension GameHudEventPatterns on GameHudEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Updated value)?  updated,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Updated() when updated != null:
return updated(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Updated value)  updated,}){
final _that = this;
switch (_that) {
case _Updated():
return updated(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Updated value)?  updated,}){
final _that = this;
switch (_that) {
case _Updated() when updated != null:
return updated(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int gold,  int lives,  int wave,  String? message)?  updated,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Updated() when updated != null:
return updated(_that.gold,_that.lives,_that.wave,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int gold,  int lives,  int wave,  String? message)  updated,}) {final _that = this;
switch (_that) {
case _Updated():
return updated(_that.gold,_that.lives,_that.wave,_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int gold,  int lives,  int wave,  String? message)?  updated,}) {final _that = this;
switch (_that) {
case _Updated() when updated != null:
return updated(_that.gold,_that.lives,_that.wave,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Updated implements GameHudEvent {
  const _Updated({required this.gold, required this.lives, required this.wave, this.message});
  

@override final  int gold;
@override final  int lives;
@override final  int wave;
@override final  String? message;

/// Create a copy of GameHudEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdatedCopyWith<_Updated> get copyWith => __$UpdatedCopyWithImpl<_Updated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Updated&&(identical(other.gold, gold) || other.gold == gold)&&(identical(other.lives, lives) || other.lives == lives)&&(identical(other.wave, wave) || other.wave == wave)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,gold,lives,wave,message);

@override
String toString() {
  return 'GameHudEvent.updated(gold: $gold, lives: $lives, wave: $wave, message: $message)';
}


}

/// @nodoc
abstract mixin class _$UpdatedCopyWith<$Res> implements $GameHudEventCopyWith<$Res> {
  factory _$UpdatedCopyWith(_Updated value, $Res Function(_Updated) _then) = __$UpdatedCopyWithImpl;
@override @useResult
$Res call({
 int gold, int lives, int wave, String? message
});




}
/// @nodoc
class __$UpdatedCopyWithImpl<$Res>
    implements _$UpdatedCopyWith<$Res> {
  __$UpdatedCopyWithImpl(this._self, this._then);

  final _Updated _self;
  final $Res Function(_Updated) _then;

/// Create a copy of GameHudEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gold = null,Object? lives = null,Object? wave = null,Object? message = freezed,}) {
  return _then(_Updated(
gold: null == gold ? _self.gold : gold // ignore: cast_nullable_to_non_nullable
as int,lives: null == lives ? _self.lives : lives // ignore: cast_nullable_to_non_nullable
as int,wave: null == wave ? _self.wave : wave // ignore: cast_nullable_to_non_nullable
as int,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$GameHudState {

 int get gold; int get lives; int get wave; String? get message;
/// Create a copy of GameHudState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameHudStateCopyWith<GameHudState> get copyWith => _$GameHudStateCopyWithImpl<GameHudState>(this as GameHudState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameHudState&&(identical(other.gold, gold) || other.gold == gold)&&(identical(other.lives, lives) || other.lives == lives)&&(identical(other.wave, wave) || other.wave == wave)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,gold,lives,wave,message);

@override
String toString() {
  return 'GameHudState(gold: $gold, lives: $lives, wave: $wave, message: $message)';
}


}

/// @nodoc
abstract mixin class $GameHudStateCopyWith<$Res>  {
  factory $GameHudStateCopyWith(GameHudState value, $Res Function(GameHudState) _then) = _$GameHudStateCopyWithImpl;
@useResult
$Res call({
 int gold, int lives, int wave, String? message
});




}
/// @nodoc
class _$GameHudStateCopyWithImpl<$Res>
    implements $GameHudStateCopyWith<$Res> {
  _$GameHudStateCopyWithImpl(this._self, this._then);

  final GameHudState _self;
  final $Res Function(GameHudState) _then;

/// Create a copy of GameHudState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gold = null,Object? lives = null,Object? wave = null,Object? message = freezed,}) {
  return _then(_self.copyWith(
gold: null == gold ? _self.gold : gold // ignore: cast_nullable_to_non_nullable
as int,lives: null == lives ? _self.lives : lives // ignore: cast_nullable_to_non_nullable
as int,wave: null == wave ? _self.wave : wave // ignore: cast_nullable_to_non_nullable
as int,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GameHudState].
extension GameHudStatePatterns on GameHudState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameHudState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameHudState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameHudState value)  $default,){
final _that = this;
switch (_that) {
case _GameHudState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameHudState value)?  $default,){
final _that = this;
switch (_that) {
case _GameHudState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int gold,  int lives,  int wave,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameHudState() when $default != null:
return $default(_that.gold,_that.lives,_that.wave,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int gold,  int lives,  int wave,  String? message)  $default,) {final _that = this;
switch (_that) {
case _GameHudState():
return $default(_that.gold,_that.lives,_that.wave,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int gold,  int lives,  int wave,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _GameHudState() when $default != null:
return $default(_that.gold,_that.lives,_that.wave,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _GameHudState implements GameHudState {
  const _GameHudState({required this.gold, required this.lives, required this.wave, this.message});
  

@override final  int gold;
@override final  int lives;
@override final  int wave;
@override final  String? message;

/// Create a copy of GameHudState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameHudStateCopyWith<_GameHudState> get copyWith => __$GameHudStateCopyWithImpl<_GameHudState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameHudState&&(identical(other.gold, gold) || other.gold == gold)&&(identical(other.lives, lives) || other.lives == lives)&&(identical(other.wave, wave) || other.wave == wave)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,gold,lives,wave,message);

@override
String toString() {
  return 'GameHudState(gold: $gold, lives: $lives, wave: $wave, message: $message)';
}


}

/// @nodoc
abstract mixin class _$GameHudStateCopyWith<$Res> implements $GameHudStateCopyWith<$Res> {
  factory _$GameHudStateCopyWith(_GameHudState value, $Res Function(_GameHudState) _then) = __$GameHudStateCopyWithImpl;
@override @useResult
$Res call({
 int gold, int lives, int wave, String? message
});




}
/// @nodoc
class __$GameHudStateCopyWithImpl<$Res>
    implements _$GameHudStateCopyWith<$Res> {
  __$GameHudStateCopyWithImpl(this._self, this._then);

  final _GameHudState _self;
  final $Res Function(_GameHudState) _then;

/// Create a copy of GameHudState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gold = null,Object? lives = null,Object? wave = null,Object? message = freezed,}) {
  return _then(_GameHudState(
gold: null == gold ? _self.gold : gold // ignore: cast_nullable_to_non_nullable
as int,lives: null == lives ? _self.lives : lives // ignore: cast_nullable_to_non_nullable
as int,wave: null == wave ? _self.wave : wave // ignore: cast_nullable_to_non_nullable
as int,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
