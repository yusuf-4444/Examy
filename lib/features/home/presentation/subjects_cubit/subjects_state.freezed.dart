// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subjects_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SubjectsState {

 BaseState<List<SubjectEntity>> get subjectsState; String get query;
/// Create a copy of SubjectsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubjectsStateCopyWith<SubjectsState> get copyWith => _$SubjectsStateCopyWithImpl<SubjectsState>(this as SubjectsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SubjectsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubjectsState&&(identical(other.subjectsState, _this.subjectsState) || other.subjectsState == _this.subjectsState)&&(identical(other.query, _this.query) || other.query == _this.query));
}


@override
int get hashCode {
  final _this = this as SubjectsState;
  return Object.hash(runtimeType,_this.subjectsState,_this.query);
}

@override
String toString() {
  final _this = this as SubjectsState;
  return 'SubjectsState(subjectsState: ${_this.subjectsState}, query: ${_this.query})';
}


}

/// @nodoc
abstract mixin class $SubjectsStateCopyWith<$Res>  {
  factory $SubjectsStateCopyWith(SubjectsState value, $Res Function(SubjectsState) _then) = _$SubjectsStateCopyWithImpl;
@useResult
$Res call({
 BaseState<List<SubjectEntity>> subjectsState, String query
});




}
/// @nodoc
class _$SubjectsStateCopyWithImpl<$Res>
    implements $SubjectsStateCopyWith<$Res> {
  _$SubjectsStateCopyWithImpl(this._self, this._then);

  final SubjectsState _self;
  final $Res Function(SubjectsState) _then;

/// Create a copy of SubjectsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? subjectsState = null,Object? query = null,}) {
  return _then(SubjectsState(
subjectsState: null == subjectsState ? _self.subjectsState : subjectsState // ignore: cast_nullable_to_non_nullable
as BaseState<List<SubjectEntity>>,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SubjectsState].
extension SubjectsStatePatterns on SubjectsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubjectsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubjectsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubjectsState value)  $default,){
final _that = this;
switch (_that) {
case _SubjectsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubjectsState value)?  $default,){
final _that = this;
switch (_that) {
case _SubjectsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BaseState<List<SubjectEntity>> subjectsState,  String query)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubjectsState() when $default != null:
return $default(_that.subjectsState,_that.query);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BaseState<List<SubjectEntity>> subjectsState,  String query)  $default,) {final _that = this;
switch (_that) {
case _SubjectsState():
return $default(_that.subjectsState,_that.query);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BaseState<List<SubjectEntity>> subjectsState,  String query)?  $default,) {final _that = this;
switch (_that) {
case _SubjectsState() when $default != null:
return $default(_that.subjectsState,_that.query);case _:
  return null;

}
}

}

/// @nodoc


class _SubjectsState extends SubjectsState {
  const _SubjectsState({this.subjectsState = const BaseState<List<SubjectEntity>>(), this.query = ""}): super._();
  

@override@JsonKey() final  BaseState<List<SubjectEntity>> subjectsState;
@override@JsonKey() final  String query;

/// Create a copy of SubjectsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubjectsStateCopyWith<_SubjectsState> get copyWith => __$SubjectsStateCopyWithImpl<_SubjectsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubjectsState&&(identical(other.subjectsState, subjectsState) || other.subjectsState == subjectsState)&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,subjectsState,query);
}

@override
String toString() {
    return 'SubjectsState(subjectsState: $subjectsState, query: $query)';
}


}

/// @nodoc
abstract mixin class _$SubjectsStateCopyWith<$Res> implements $SubjectsStateCopyWith<$Res> {
  factory _$SubjectsStateCopyWith(_SubjectsState value, $Res Function(_SubjectsState) _then) = __$SubjectsStateCopyWithImpl;
@override @useResult
$Res call({
 BaseState<List<SubjectEntity>> subjectsState, String query
});




}
/// @nodoc
class __$SubjectsStateCopyWithImpl<$Res>
    implements _$SubjectsStateCopyWith<$Res> {
  __$SubjectsStateCopyWithImpl(this._self, this._then);

  final _SubjectsState _self;
  final $Res Function(_SubjectsState) _then;

/// Create a copy of SubjectsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? subjectsState = null,Object? query = null,}) {
  return _then(_SubjectsState(
subjectsState: null == subjectsState ? _self.subjectsState : subjectsState // ignore: cast_nullable_to_non_nullable
as BaseState<List<SubjectEntity>>,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
