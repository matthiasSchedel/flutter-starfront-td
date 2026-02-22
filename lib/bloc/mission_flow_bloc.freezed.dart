// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mission_flow_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MissionFlowEvent {

 bool get victory;
/// Create a copy of MissionFlowEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MissionFlowEventCopyWith<MissionFlowEvent> get copyWith => _$MissionFlowEventCopyWithImpl<MissionFlowEvent>(this as MissionFlowEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MissionFlowEvent&&(identical(other.victory, victory) || other.victory == victory));
}


@override
int get hashCode => Object.hash(runtimeType,victory);

@override
String toString() {
  return 'MissionFlowEvent(victory: $victory)';
}


}

/// @nodoc
abstract mixin class $MissionFlowEventCopyWith<$Res>  {
  factory $MissionFlowEventCopyWith(MissionFlowEvent value, $Res Function(MissionFlowEvent) _then) = _$MissionFlowEventCopyWithImpl;
@useResult
$Res call({
 bool victory
});




}
/// @nodoc
class _$MissionFlowEventCopyWithImpl<$Res>
    implements $MissionFlowEventCopyWith<$Res> {
  _$MissionFlowEventCopyWithImpl(this._self, this._then);

  final MissionFlowEvent _self;
  final $Res Function(MissionFlowEvent) _then;

/// Create a copy of MissionFlowEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? victory = null,}) {
  return _then(_self.copyWith(
victory: null == victory ? _self.victory : victory // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MissionFlowEvent].
extension MissionFlowEventPatterns on MissionFlowEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Completed value)?  completed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Completed() when completed != null:
return completed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Completed value)  completed,}){
final _that = this;
switch (_that) {
case _Completed():
return completed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Completed value)?  completed,}){
final _that = this;
switch (_that) {
case _Completed() when completed != null:
return completed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool victory)?  completed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Completed() when completed != null:
return completed(_that.victory);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool victory)  completed,}) {final _that = this;
switch (_that) {
case _Completed():
return completed(_that.victory);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool victory)?  completed,}) {final _that = this;
switch (_that) {
case _Completed() when completed != null:
return completed(_that.victory);case _:
  return null;

}
}

}

/// @nodoc


class _Completed implements MissionFlowEvent {
  const _Completed(this.victory);
  

@override final  bool victory;

/// Create a copy of MissionFlowEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompletedCopyWith<_Completed> get copyWith => __$CompletedCopyWithImpl<_Completed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Completed&&(identical(other.victory, victory) || other.victory == victory));
}


@override
int get hashCode => Object.hash(runtimeType,victory);

@override
String toString() {
  return 'MissionFlowEvent.completed(victory: $victory)';
}


}

/// @nodoc
abstract mixin class _$CompletedCopyWith<$Res> implements $MissionFlowEventCopyWith<$Res> {
  factory _$CompletedCopyWith(_Completed value, $Res Function(_Completed) _then) = __$CompletedCopyWithImpl;
@override @useResult
$Res call({
 bool victory
});




}
/// @nodoc
class __$CompletedCopyWithImpl<$Res>
    implements _$CompletedCopyWith<$Res> {
  __$CompletedCopyWithImpl(this._self, this._then);

  final _Completed _self;
  final $Res Function(_Completed) _then;

/// Create a copy of MissionFlowEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? victory = null,}) {
  return _then(_Completed(
null == victory ? _self.victory : victory // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$MissionFlowState {

 bool get missionFinished; bool get victory;
/// Create a copy of MissionFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MissionFlowStateCopyWith<MissionFlowState> get copyWith => _$MissionFlowStateCopyWithImpl<MissionFlowState>(this as MissionFlowState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MissionFlowState&&(identical(other.missionFinished, missionFinished) || other.missionFinished == missionFinished)&&(identical(other.victory, victory) || other.victory == victory));
}


@override
int get hashCode => Object.hash(runtimeType,missionFinished,victory);

@override
String toString() {
  return 'MissionFlowState(missionFinished: $missionFinished, victory: $victory)';
}


}

/// @nodoc
abstract mixin class $MissionFlowStateCopyWith<$Res>  {
  factory $MissionFlowStateCopyWith(MissionFlowState value, $Res Function(MissionFlowState) _then) = _$MissionFlowStateCopyWithImpl;
@useResult
$Res call({
 bool missionFinished, bool victory
});




}
/// @nodoc
class _$MissionFlowStateCopyWithImpl<$Res>
    implements $MissionFlowStateCopyWith<$Res> {
  _$MissionFlowStateCopyWithImpl(this._self, this._then);

  final MissionFlowState _self;
  final $Res Function(MissionFlowState) _then;

/// Create a copy of MissionFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? missionFinished = null,Object? victory = null,}) {
  return _then(_self.copyWith(
missionFinished: null == missionFinished ? _self.missionFinished : missionFinished // ignore: cast_nullable_to_non_nullable
as bool,victory: null == victory ? _self.victory : victory // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MissionFlowState].
extension MissionFlowStatePatterns on MissionFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MissionFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MissionFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MissionFlowState value)  $default,){
final _that = this;
switch (_that) {
case _MissionFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MissionFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _MissionFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool missionFinished,  bool victory)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MissionFlowState() when $default != null:
return $default(_that.missionFinished,_that.victory);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool missionFinished,  bool victory)  $default,) {final _that = this;
switch (_that) {
case _MissionFlowState():
return $default(_that.missionFinished,_that.victory);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool missionFinished,  bool victory)?  $default,) {final _that = this;
switch (_that) {
case _MissionFlowState() when $default != null:
return $default(_that.missionFinished,_that.victory);case _:
  return null;

}
}

}

/// @nodoc


class _MissionFlowState implements MissionFlowState {
  const _MissionFlowState({this.missionFinished = false, this.victory = false});
  

@override@JsonKey() final  bool missionFinished;
@override@JsonKey() final  bool victory;

/// Create a copy of MissionFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MissionFlowStateCopyWith<_MissionFlowState> get copyWith => __$MissionFlowStateCopyWithImpl<_MissionFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MissionFlowState&&(identical(other.missionFinished, missionFinished) || other.missionFinished == missionFinished)&&(identical(other.victory, victory) || other.victory == victory));
}


@override
int get hashCode => Object.hash(runtimeType,missionFinished,victory);

@override
String toString() {
  return 'MissionFlowState(missionFinished: $missionFinished, victory: $victory)';
}


}

/// @nodoc
abstract mixin class _$MissionFlowStateCopyWith<$Res> implements $MissionFlowStateCopyWith<$Res> {
  factory _$MissionFlowStateCopyWith(_MissionFlowState value, $Res Function(_MissionFlowState) _then) = __$MissionFlowStateCopyWithImpl;
@override @useResult
$Res call({
 bool missionFinished, bool victory
});




}
/// @nodoc
class __$MissionFlowStateCopyWithImpl<$Res>
    implements _$MissionFlowStateCopyWith<$Res> {
  __$MissionFlowStateCopyWithImpl(this._self, this._then);

  final _MissionFlowState _self;
  final $Res Function(_MissionFlowState) _then;

/// Create a copy of MissionFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? missionFinished = null,Object? victory = null,}) {
  return _then(_MissionFlowState(
missionFinished: null == missionFinished ? _self.missionFinished : missionFinished // ignore: cast_nullable_to_non_nullable
as bool,victory: null == victory ? _self.victory : victory // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
