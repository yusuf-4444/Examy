// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exams_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExamsState {

 BaseState<List<ExamEntity>> get examsState; SubjectEntity? get selectedSubject;
/// Create a copy of ExamsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamsStateCopyWith<ExamsState> get copyWith => _$ExamsStateCopyWithImpl<ExamsState>(this as ExamsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ExamsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamsState&&(identical(other.examsState, _this.examsState) || other.examsState == _this.examsState)&&(identical(other.selectedSubject, _this.selectedSubject) || other.selectedSubject == _this.selectedSubject));
}


@override
int get hashCode {
  final _this = this as ExamsState;
  return Object.hash(runtimeType,_this.examsState,_this.selectedSubject);
}

@override
String toString() {
  final _this = this as ExamsState;
  return 'ExamsState(examsState: ${_this.examsState}, selectedSubject: ${_this.selectedSubject})';
}


}

/// @nodoc
abstract mixin class $ExamsStateCopyWith<$Res>  {
  factory $ExamsStateCopyWith(ExamsState value, $Res Function(ExamsState) _then) = _$ExamsStateCopyWithImpl;
@useResult
$Res call({
 BaseState<List<ExamEntity>> examsState, SubjectEntity? selectedSubject
});




}
/// @nodoc
class _$ExamsStateCopyWithImpl<$Res>
    implements $ExamsStateCopyWith<$Res> {
  _$ExamsStateCopyWithImpl(this._self, this._then);

  final ExamsState _self;
  final $Res Function(ExamsState) _then;

/// Create a copy of ExamsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? examsState = null,Object? selectedSubject = freezed,}) {
  return _then(ExamsState(
examsState: null == examsState ? _self.examsState : examsState // ignore: cast_nullable_to_non_nullable
as BaseState<List<ExamEntity>>,selectedSubject: freezed == selectedSubject ? _self.selectedSubject : selectedSubject // ignore: cast_nullable_to_non_nullable
as SubjectEntity?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExamsState].
extension ExamsStatePatterns on ExamsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamsState value)  $default,){
final _that = this;
switch (_that) {
case _ExamsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamsState value)?  $default,){
final _that = this;
switch (_that) {
case _ExamsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BaseState<List<ExamEntity>> examsState,  SubjectEntity? selectedSubject)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamsState() when $default != null:
return $default(_that.examsState,_that.selectedSubject);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BaseState<List<ExamEntity>> examsState,  SubjectEntity? selectedSubject)  $default,) {final _that = this;
switch (_that) {
case _ExamsState():
return $default(_that.examsState,_that.selectedSubject);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BaseState<List<ExamEntity>> examsState,  SubjectEntity? selectedSubject)?  $default,) {final _that = this;
switch (_that) {
case _ExamsState() when $default != null:
return $default(_that.examsState,_that.selectedSubject);case _:
  return null;

}
}

}

/// @nodoc


class _ExamsState extends ExamsState {
  const _ExamsState({this.examsState = const BaseState<List<ExamEntity>>(), this.selectedSubject}): super._();
  

@override@JsonKey() final  BaseState<List<ExamEntity>> examsState;
@override final  SubjectEntity? selectedSubject;

/// Create a copy of ExamsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamsStateCopyWith<_ExamsState> get copyWith => __$ExamsStateCopyWithImpl<_ExamsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamsState&&(identical(other.examsState, examsState) || other.examsState == examsState)&&(identical(other.selectedSubject, selectedSubject) || other.selectedSubject == selectedSubject));
}


@override
int get hashCode {
    return Object.hash(runtimeType,examsState,selectedSubject);
}

@override
String toString() {
    return 'ExamsState(examsState: $examsState, selectedSubject: $selectedSubject)';
}


}

/// @nodoc
abstract mixin class _$ExamsStateCopyWith<$Res> implements $ExamsStateCopyWith<$Res> {
  factory _$ExamsStateCopyWith(_ExamsState value, $Res Function(_ExamsState) _then) = __$ExamsStateCopyWithImpl;
@override @useResult
$Res call({
 BaseState<List<ExamEntity>> examsState, SubjectEntity? selectedSubject
});




}
/// @nodoc
class __$ExamsStateCopyWithImpl<$Res>
    implements _$ExamsStateCopyWith<$Res> {
  __$ExamsStateCopyWithImpl(this._self, this._then);

  final _ExamsState _self;
  final $Res Function(_ExamsState) _then;

/// Create a copy of ExamsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? examsState = null,Object? selectedSubject = freezed,}) {
  return _then(_ExamsState(
examsState: null == examsState ? _self.examsState : examsState // ignore: cast_nullable_to_non_nullable
as BaseState<List<ExamEntity>>,selectedSubject: freezed == selectedSubject ? _self.selectedSubject : selectedSubject // ignore: cast_nullable_to_non_nullable
as SubjectEntity?,
  ));
}


}

// dart format on
