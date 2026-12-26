// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'forget_password_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ForgetPasswordEntity {

 String get email;
/// Create a copy of ForgetPasswordEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ForgetPasswordEntityCopyWith<ForgetPasswordEntity> get copyWith => _$ForgetPasswordEntityCopyWithImpl<ForgetPasswordEntity>(this as ForgetPasswordEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ForgetPasswordEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ForgetPasswordEntity&&(identical(other.email, _this.email) || other.email == _this.email));
}


@override
int get hashCode {
  final _this = this as ForgetPasswordEntity;
  return Object.hash(runtimeType,_this.email);
}

@override
String toString() {
  final _this = this as ForgetPasswordEntity;
  return 'ForgetPasswordEntity(email: ${_this.email})';
}


}

/// @nodoc
abstract mixin class $ForgetPasswordEntityCopyWith<$Res>  {
  factory $ForgetPasswordEntityCopyWith(ForgetPasswordEntity value, $Res Function(ForgetPasswordEntity) _then) = _$ForgetPasswordEntityCopyWithImpl;
@useResult
$Res call({
 String email
});




}
/// @nodoc
class _$ForgetPasswordEntityCopyWithImpl<$Res>
    implements $ForgetPasswordEntityCopyWith<$Res> {
  _$ForgetPasswordEntityCopyWithImpl(this._self, this._then);

  final ForgetPasswordEntity _self;
  final $Res Function(ForgetPasswordEntity) _then;

/// Create a copy of ForgetPasswordEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,}) {
  return _then(ForgetPasswordEntity(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ForgetPasswordEntity].
extension ForgetPasswordEntityPatterns on ForgetPasswordEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ForgetPasswordEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ForgetPasswordEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ForgetPasswordEntity value)  $default,){
final _that = this;
switch (_that) {
case _ForgetPasswordEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ForgetPasswordEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ForgetPasswordEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ForgetPasswordEntity() when $default != null:
return $default(_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String email)  $default,) {final _that = this;
switch (_that) {
case _ForgetPasswordEntity():
return $default(_that.email);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String email)?  $default,) {final _that = this;
switch (_that) {
case _ForgetPasswordEntity() when $default != null:
return $default(_that.email);case _:
  return null;

}
}

}

/// @nodoc


class _ForgetPasswordEntity implements ForgetPasswordEntity {
  const _ForgetPasswordEntity({required this.email});
  

@override final  String email;

/// Create a copy of ForgetPasswordEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ForgetPasswordEntityCopyWith<_ForgetPasswordEntity> get copyWith => __$ForgetPasswordEntityCopyWithImpl<_ForgetPasswordEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ForgetPasswordEntity&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email);
}

@override
String toString() {
    return 'ForgetPasswordEntity(email: $email)';
}


}

/// @nodoc
abstract mixin class _$ForgetPasswordEntityCopyWith<$Res> implements $ForgetPasswordEntityCopyWith<$Res> {
  factory _$ForgetPasswordEntityCopyWith(_ForgetPasswordEntity value, $Res Function(_ForgetPasswordEntity) _then) = __$ForgetPasswordEntityCopyWithImpl;
@override @useResult
$Res call({
 String email
});




}
/// @nodoc
class __$ForgetPasswordEntityCopyWithImpl<$Res>
    implements _$ForgetPasswordEntityCopyWith<$Res> {
  __$ForgetPasswordEntityCopyWithImpl(this._self, this._then);

  final _ForgetPasswordEntity _self;
  final $Res Function(_ForgetPasswordEntity) _then;

/// Create a copy of ForgetPasswordEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,}) {
  return _then(_ForgetPasswordEntity(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
