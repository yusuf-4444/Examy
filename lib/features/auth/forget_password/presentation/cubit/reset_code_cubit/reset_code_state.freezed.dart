// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reset_code_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ResetCodeState {

 BaseState<bool> get verifyCodeState; BaseState<bool> get resendCodeState;
/// Create a copy of ResetCodeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResetCodeStateCopyWith<ResetCodeState> get copyWith => _$ResetCodeStateCopyWithImpl<ResetCodeState>(this as ResetCodeState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ResetCodeState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetCodeState&&(identical(other.verifyCodeState, _this.verifyCodeState) || other.verifyCodeState == _this.verifyCodeState)&&(identical(other.resendCodeState, _this.resendCodeState) || other.resendCodeState == _this.resendCodeState));
}


@override
int get hashCode {
  final _this = this as ResetCodeState;
  return Object.hash(runtimeType,_this.verifyCodeState,_this.resendCodeState);
}

@override
String toString() {
  final _this = this as ResetCodeState;
  return 'ResetCodeState(verifyCodeState: ${_this.verifyCodeState}, resendCodeState: ${_this.resendCodeState})';
}


}

/// @nodoc
abstract mixin class $ResetCodeStateCopyWith<$Res>  {
  factory $ResetCodeStateCopyWith(ResetCodeState value, $Res Function(ResetCodeState) _then) = _$ResetCodeStateCopyWithImpl;
@useResult
$Res call({
 BaseState<bool> verifyCodeState, BaseState<bool> resendCodeState
});




}
/// @nodoc
class _$ResetCodeStateCopyWithImpl<$Res>
    implements $ResetCodeStateCopyWith<$Res> {
  _$ResetCodeStateCopyWithImpl(this._self, this._then);

  final ResetCodeState _self;
  final $Res Function(ResetCodeState) _then;

/// Create a copy of ResetCodeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? verifyCodeState = null,Object? resendCodeState = null,}) {
  return _then(ResetCodeState(
verifyCodeState: null == verifyCodeState ? _self.verifyCodeState : verifyCodeState // ignore: cast_nullable_to_non_nullable
as BaseState<bool>,resendCodeState: null == resendCodeState ? _self.resendCodeState : resendCodeState // ignore: cast_nullable_to_non_nullable
as BaseState<bool>,
  ));
}

}


/// Adds pattern-matching-related methods to [ResetCodeState].
extension ResetCodeStatePatterns on ResetCodeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResetCodeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResetCodeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResetCodeState value)  $default,){
final _that = this;
switch (_that) {
case _ResetCodeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResetCodeState value)?  $default,){
final _that = this;
switch (_that) {
case _ResetCodeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BaseState<bool> verifyCodeState,  BaseState<bool> resendCodeState)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResetCodeState() when $default != null:
return $default(_that.verifyCodeState,_that.resendCodeState);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BaseState<bool> verifyCodeState,  BaseState<bool> resendCodeState)  $default,) {final _that = this;
switch (_that) {
case _ResetCodeState():
return $default(_that.verifyCodeState,_that.resendCodeState);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BaseState<bool> verifyCodeState,  BaseState<bool> resendCodeState)?  $default,) {final _that = this;
switch (_that) {
case _ResetCodeState() when $default != null:
return $default(_that.verifyCodeState,_that.resendCodeState);case _:
  return null;

}
}

}

/// @nodoc


class _ResetCodeState implements ResetCodeState {
  const _ResetCodeState({this.verifyCodeState = const BaseState<bool>(), this.resendCodeState = const BaseState<bool>()});
  

@override@JsonKey() final  BaseState<bool> verifyCodeState;
@override@JsonKey() final  BaseState<bool> resendCodeState;

/// Create a copy of ResetCodeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResetCodeStateCopyWith<_ResetCodeState> get copyWith => __$ResetCodeStateCopyWithImpl<_ResetCodeState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetCodeState&&(identical(other.verifyCodeState, verifyCodeState) || other.verifyCodeState == verifyCodeState)&&(identical(other.resendCodeState, resendCodeState) || other.resendCodeState == resendCodeState));
}


@override
int get hashCode {
    return Object.hash(runtimeType,verifyCodeState,resendCodeState);
}

@override
String toString() {
    return 'ResetCodeState(verifyCodeState: $verifyCodeState, resendCodeState: $resendCodeState)';
}


}

/// @nodoc
abstract mixin class _$ResetCodeStateCopyWith<$Res> implements $ResetCodeStateCopyWith<$Res> {
  factory _$ResetCodeStateCopyWith(_ResetCodeState value, $Res Function(_ResetCodeState) _then) = __$ResetCodeStateCopyWithImpl;
@override @useResult
$Res call({
 BaseState<bool> verifyCodeState, BaseState<bool> resendCodeState
});




}
/// @nodoc
class __$ResetCodeStateCopyWithImpl<$Res>
    implements _$ResetCodeStateCopyWith<$Res> {
  __$ResetCodeStateCopyWithImpl(this._self, this._then);

  final _ResetCodeState _self;
  final $Res Function(_ResetCodeState) _then;

/// Create a copy of ResetCodeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? verifyCodeState = null,Object? resendCodeState = null,}) {
  return _then(_ResetCodeState(
verifyCodeState: null == verifyCodeState ? _self.verifyCodeState : verifyCodeState // ignore: cast_nullable_to_non_nullable
as BaseState<bool>,resendCodeState: null == resendCodeState ? _self.resendCodeState : resendCodeState // ignore: cast_nullable_to_non_nullable
as BaseState<bool>,
  ));
}


}

// dart format on
