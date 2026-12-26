// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reset_code_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ResetCodeEntity {

 String get code;
/// Create a copy of ResetCodeEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResetCodeEntityCopyWith<ResetCodeEntity> get copyWith => _$ResetCodeEntityCopyWithImpl<ResetCodeEntity>(this as ResetCodeEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ResetCodeEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetCodeEntity&&(identical(other.code, _this.code) || other.code == _this.code));
}


@override
int get hashCode {
  final _this = this as ResetCodeEntity;
  return Object.hash(runtimeType,_this.code);
}

@override
String toString() {
  final _this = this as ResetCodeEntity;
  return 'ResetCodeEntity(code: ${_this.code})';
}


}

/// @nodoc
abstract mixin class $ResetCodeEntityCopyWith<$Res>  {
  factory $ResetCodeEntityCopyWith(ResetCodeEntity value, $Res Function(ResetCodeEntity) _then) = _$ResetCodeEntityCopyWithImpl;
@useResult
$Res call({
 String code
});




}
/// @nodoc
class _$ResetCodeEntityCopyWithImpl<$Res>
    implements $ResetCodeEntityCopyWith<$Res> {
  _$ResetCodeEntityCopyWithImpl(this._self, this._then);

  final ResetCodeEntity _self;
  final $Res Function(ResetCodeEntity) _then;

/// Create a copy of ResetCodeEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,}) {
  return _then(ResetCodeEntity(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ResetCodeEntity].
extension ResetCodeEntityPatterns on ResetCodeEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResetCodeEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResetCodeEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResetCodeEntity value)  $default,){
final _that = this;
switch (_that) {
case _ResetCodeEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResetCodeEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ResetCodeEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResetCodeEntity() when $default != null:
return $default(_that.code);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code)  $default,) {final _that = this;
switch (_that) {
case _ResetCodeEntity():
return $default(_that.code);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code)?  $default,) {final _that = this;
switch (_that) {
case _ResetCodeEntity() when $default != null:
return $default(_that.code);case _:
  return null;

}
}

}

/// @nodoc


class _ResetCodeEntity implements ResetCodeEntity {
  const _ResetCodeEntity({required this.code});
  

@override final  String code;

/// Create a copy of ResetCodeEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResetCodeEntityCopyWith<_ResetCodeEntity> get copyWith => __$ResetCodeEntityCopyWithImpl<_ResetCodeEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetCodeEntity&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code);
}

@override
String toString() {
    return 'ResetCodeEntity(code: $code)';
}


}

/// @nodoc
abstract mixin class _$ResetCodeEntityCopyWith<$Res> implements $ResetCodeEntityCopyWith<$Res> {
  factory _$ResetCodeEntityCopyWith(_ResetCodeEntity value, $Res Function(_ResetCodeEntity) _then) = __$ResetCodeEntityCopyWithImpl;
@override @useResult
$Res call({
 String code
});




}
/// @nodoc
class __$ResetCodeEntityCopyWithImpl<$Res>
    implements _$ResetCodeEntityCopyWith<$Res> {
  __$ResetCodeEntityCopyWithImpl(this._self, this._then);

  final _ResetCodeEntity _self;
  final $Res Function(_ResetCodeEntity) _then;

/// Create a copy of ResetCodeEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,}) {
  return _then(_ResetCodeEntity(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
