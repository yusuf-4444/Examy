// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileState {

 BaseState<ChangePasswordEntity> get changePasswordState; BaseState<ProfileEntity> get userProfileState; BaseState<ProfileEntity> get updateProfileState;
/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileStateCopyWith<ProfileState> get copyWith => _$ProfileStateCopyWithImpl<ProfileState>(this as ProfileState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProfileState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileState&&(identical(other.changePasswordState, _this.changePasswordState) || other.changePasswordState == _this.changePasswordState)&&(identical(other.userProfileState, _this.userProfileState) || other.userProfileState == _this.userProfileState)&&(identical(other.updateProfileState, _this.updateProfileState) || other.updateProfileState == _this.updateProfileState));
}


@override
int get hashCode {
  final _this = this as ProfileState;
  return Object.hash(runtimeType,_this.changePasswordState,_this.userProfileState,_this.updateProfileState);
}

@override
String toString() {
  final _this = this as ProfileState;
  return 'ProfileState(changePasswordState: ${_this.changePasswordState}, userProfileState: ${_this.userProfileState}, updateProfileState: ${_this.updateProfileState})';
}


}

/// @nodoc
abstract mixin class $ProfileStateCopyWith<$Res>  {
  factory $ProfileStateCopyWith(ProfileState value, $Res Function(ProfileState) _then) = _$ProfileStateCopyWithImpl;
@useResult
$Res call({
 BaseState<ChangePasswordEntity> changePasswordState, BaseState<ProfileEntity> userProfileState, BaseState<ProfileEntity> updateProfileState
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
@pragma('vm:prefer-inline') @override $Res call({Object? changePasswordState = null,Object? userProfileState = null,Object? updateProfileState = null,}) {
  return _then(ProfileState(
changePasswordState: null == changePasswordState ? _self.changePasswordState : changePasswordState // ignore: cast_nullable_to_non_nullable
as BaseState<ChangePasswordEntity>,userProfileState: null == userProfileState ? _self.userProfileState : userProfileState // ignore: cast_nullable_to_non_nullable
as BaseState<ProfileEntity>,updateProfileState: null == updateProfileState ? _self.updateProfileState : updateProfileState // ignore: cast_nullable_to_non_nullable
as BaseState<ProfileEntity>,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BaseState<ChangePasswordEntity> changePasswordState,  BaseState<ProfileEntity> userProfileState,  BaseState<ProfileEntity> updateProfileState)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
return $default(_that.changePasswordState,_that.userProfileState,_that.updateProfileState);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BaseState<ChangePasswordEntity> changePasswordState,  BaseState<ProfileEntity> userProfileState,  BaseState<ProfileEntity> updateProfileState)  $default,) {final _that = this;
switch (_that) {
case _ProfileState():
return $default(_that.changePasswordState,_that.userProfileState,_that.updateProfileState);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BaseState<ChangePasswordEntity> changePasswordState,  BaseState<ProfileEntity> userProfileState,  BaseState<ProfileEntity> updateProfileState)?  $default,) {final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
return $default(_that.changePasswordState,_that.userProfileState,_that.updateProfileState);case _:
  return null;

}
}

}

/// @nodoc


class _ProfileState implements ProfileState {
  const _ProfileState({this.changePasswordState = const BaseState<ChangePasswordEntity>(), this.userProfileState = const BaseState<ProfileEntity>(), this.updateProfileState = const BaseState<ProfileEntity>()});
  

@override@JsonKey() final  BaseState<ChangePasswordEntity> changePasswordState;
@override@JsonKey() final  BaseState<ProfileEntity> userProfileState;
@override@JsonKey() final  BaseState<ProfileEntity> updateProfileState;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileStateCopyWith<_ProfileState> get copyWith => __$ProfileStateCopyWithImpl<_ProfileState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileState&&(identical(other.changePasswordState, changePasswordState) || other.changePasswordState == changePasswordState)&&(identical(other.userProfileState, userProfileState) || other.userProfileState == userProfileState)&&(identical(other.updateProfileState, updateProfileState) || other.updateProfileState == updateProfileState));
}


@override
int get hashCode {
    return Object.hash(runtimeType,changePasswordState,userProfileState,updateProfileState);
}

@override
String toString() {
    return 'ProfileState(changePasswordState: $changePasswordState, userProfileState: $userProfileState, updateProfileState: $updateProfileState)';
}


}

/// @nodoc
abstract mixin class _$ProfileStateCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory _$ProfileStateCopyWith(_ProfileState value, $Res Function(_ProfileState) _then) = __$ProfileStateCopyWithImpl;
@override @useResult
$Res call({
 BaseState<ChangePasswordEntity> changePasswordState, BaseState<ProfileEntity> userProfileState, BaseState<ProfileEntity> updateProfileState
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
@override @pragma('vm:prefer-inline') $Res call({Object? changePasswordState = null,Object? userProfileState = null,Object? updateProfileState = null,}) {
  return _then(_ProfileState(
changePasswordState: null == changePasswordState ? _self.changePasswordState : changePasswordState // ignore: cast_nullable_to_non_nullable
as BaseState<ChangePasswordEntity>,userProfileState: null == userProfileState ? _self.userProfileState : userProfileState // ignore: cast_nullable_to_non_nullable
as BaseState<ProfileEntity>,updateProfileState: null == updateProfileState ? _self.updateProfileState : updateProfileState // ignore: cast_nullable_to_non_nullable
as BaseState<ProfileEntity>,
  ));
}


}

// dart format on
