// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'campaign_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CampaignEvent {

 String get missionId;
/// Create a copy of CampaignEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CampaignEventCopyWith<CampaignEvent> get copyWith => _$CampaignEventCopyWithImpl<CampaignEvent>(this as CampaignEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CampaignEvent&&(identical(other.missionId, missionId) || other.missionId == missionId));
}


@override
int get hashCode => Object.hash(runtimeType,missionId);

@override
String toString() {
  return 'CampaignEvent(missionId: $missionId)';
}


}

/// @nodoc
abstract mixin class $CampaignEventCopyWith<$Res>  {
  factory $CampaignEventCopyWith(CampaignEvent value, $Res Function(CampaignEvent) _then) = _$CampaignEventCopyWithImpl;
@useResult
$Res call({
 String missionId
});




}
/// @nodoc
class _$CampaignEventCopyWithImpl<$Res>
    implements $CampaignEventCopyWith<$Res> {
  _$CampaignEventCopyWithImpl(this._self, this._then);

  final CampaignEvent _self;
  final $Res Function(CampaignEvent) _then;

/// Create a copy of CampaignEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? missionId = null,}) {
  return _then(_self.copyWith(
missionId: null == missionId ? _self.missionId : missionId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CampaignEvent].
extension CampaignEventPatterns on CampaignEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _SelectMission value)?  selectMission,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SelectMission() when selectMission != null:
return selectMission(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _SelectMission value)  selectMission,}){
final _that = this;
switch (_that) {
case _SelectMission():
return selectMission(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _SelectMission value)?  selectMission,}){
final _that = this;
switch (_that) {
case _SelectMission() when selectMission != null:
return selectMission(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String missionId)?  selectMission,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SelectMission() when selectMission != null:
return selectMission(_that.missionId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String missionId)  selectMission,}) {final _that = this;
switch (_that) {
case _SelectMission():
return selectMission(_that.missionId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String missionId)?  selectMission,}) {final _that = this;
switch (_that) {
case _SelectMission() when selectMission != null:
return selectMission(_that.missionId);case _:
  return null;

}
}

}

/// @nodoc


class _SelectMission implements CampaignEvent {
  const _SelectMission(this.missionId);
  

@override final  String missionId;

/// Create a copy of CampaignEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SelectMissionCopyWith<_SelectMission> get copyWith => __$SelectMissionCopyWithImpl<_SelectMission>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SelectMission&&(identical(other.missionId, missionId) || other.missionId == missionId));
}


@override
int get hashCode => Object.hash(runtimeType,missionId);

@override
String toString() {
  return 'CampaignEvent.selectMission(missionId: $missionId)';
}


}

/// @nodoc
abstract mixin class _$SelectMissionCopyWith<$Res> implements $CampaignEventCopyWith<$Res> {
  factory _$SelectMissionCopyWith(_SelectMission value, $Res Function(_SelectMission) _then) = __$SelectMissionCopyWithImpl;
@override @useResult
$Res call({
 String missionId
});




}
/// @nodoc
class __$SelectMissionCopyWithImpl<$Res>
    implements _$SelectMissionCopyWith<$Res> {
  __$SelectMissionCopyWithImpl(this._self, this._then);

  final _SelectMission _self;
  final $Res Function(_SelectMission) _then;

/// Create a copy of CampaignEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? missionId = null,}) {
  return _then(_SelectMission(
null == missionId ? _self.missionId : missionId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$CampaignState {

 String? get selectedMissionId;
/// Create a copy of CampaignState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CampaignStateCopyWith<CampaignState> get copyWith => _$CampaignStateCopyWithImpl<CampaignState>(this as CampaignState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CampaignState&&(identical(other.selectedMissionId, selectedMissionId) || other.selectedMissionId == selectedMissionId));
}


@override
int get hashCode => Object.hash(runtimeType,selectedMissionId);

@override
String toString() {
  return 'CampaignState(selectedMissionId: $selectedMissionId)';
}


}

/// @nodoc
abstract mixin class $CampaignStateCopyWith<$Res>  {
  factory $CampaignStateCopyWith(CampaignState value, $Res Function(CampaignState) _then) = _$CampaignStateCopyWithImpl;
@useResult
$Res call({
 String? selectedMissionId
});




}
/// @nodoc
class _$CampaignStateCopyWithImpl<$Res>
    implements $CampaignStateCopyWith<$Res> {
  _$CampaignStateCopyWithImpl(this._self, this._then);

  final CampaignState _self;
  final $Res Function(CampaignState) _then;

/// Create a copy of CampaignState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedMissionId = freezed,}) {
  return _then(_self.copyWith(
selectedMissionId: freezed == selectedMissionId ? _self.selectedMissionId : selectedMissionId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CampaignState].
extension CampaignStatePatterns on CampaignState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CampaignState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CampaignState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CampaignState value)  $default,){
final _that = this;
switch (_that) {
case _CampaignState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CampaignState value)?  $default,){
final _that = this;
switch (_that) {
case _CampaignState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? selectedMissionId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CampaignState() when $default != null:
return $default(_that.selectedMissionId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? selectedMissionId)  $default,) {final _that = this;
switch (_that) {
case _CampaignState():
return $default(_that.selectedMissionId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? selectedMissionId)?  $default,) {final _that = this;
switch (_that) {
case _CampaignState() when $default != null:
return $default(_that.selectedMissionId);case _:
  return null;

}
}

}

/// @nodoc


class _CampaignState implements CampaignState {
  const _CampaignState({this.selectedMissionId});
  

@override final  String? selectedMissionId;

/// Create a copy of CampaignState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CampaignStateCopyWith<_CampaignState> get copyWith => __$CampaignStateCopyWithImpl<_CampaignState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CampaignState&&(identical(other.selectedMissionId, selectedMissionId) || other.selectedMissionId == selectedMissionId));
}


@override
int get hashCode => Object.hash(runtimeType,selectedMissionId);

@override
String toString() {
  return 'CampaignState(selectedMissionId: $selectedMissionId)';
}


}

/// @nodoc
abstract mixin class _$CampaignStateCopyWith<$Res> implements $CampaignStateCopyWith<$Res> {
  factory _$CampaignStateCopyWith(_CampaignState value, $Res Function(_CampaignState) _then) = __$CampaignStateCopyWithImpl;
@override @useResult
$Res call({
 String? selectedMissionId
});




}
/// @nodoc
class __$CampaignStateCopyWithImpl<$Res>
    implements _$CampaignStateCopyWith<$Res> {
  __$CampaignStateCopyWithImpl(this._self, this._then);

  final _CampaignState _self;
  final $Res Function(_CampaignState) _then;

/// Create a copy of CampaignState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedMissionId = freezed,}) {
  return _then(_CampaignState(
selectedMissionId: freezed == selectedMissionId ? _self.selectedMissionId : selectedMissionId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
