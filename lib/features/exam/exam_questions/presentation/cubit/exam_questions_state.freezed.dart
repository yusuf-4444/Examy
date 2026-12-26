// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exam_questions_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExamQuestionsState {

 BaseState<List<QuestionEntity>> get questionsState; int get currentIndex; Map<String, Set<String>> get answers; int get reamaningTime; bool get isSubmitting; BaseState<ExamResultEntity> get resultState; String get examId; int get durationMinutes;
/// Create a copy of ExamQuestionsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamQuestionsStateCopyWith<ExamQuestionsState> get copyWith => _$ExamQuestionsStateCopyWithImpl<ExamQuestionsState>(this as ExamQuestionsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ExamQuestionsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamQuestionsState&&(identical(other.questionsState, _this.questionsState) || other.questionsState == _this.questionsState)&&(identical(other.currentIndex, _this.currentIndex) || other.currentIndex == _this.currentIndex)&&const DeepCollectionEquality().equals(other.answers, _this.answers)&&(identical(other.reamaningTime, _this.reamaningTime) || other.reamaningTime == _this.reamaningTime)&&(identical(other.isSubmitting, _this.isSubmitting) || other.isSubmitting == _this.isSubmitting)&&(identical(other.resultState, _this.resultState) || other.resultState == _this.resultState)&&(identical(other.examId, _this.examId) || other.examId == _this.examId)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes));
}


@override
int get hashCode {
  final _this = this as ExamQuestionsState;
  return Object.hash(runtimeType,_this.questionsState,_this.currentIndex,const DeepCollectionEquality().hash(_this.answers),_this.reamaningTime,_this.isSubmitting,_this.resultState,_this.examId,_this.durationMinutes);
}

@override
String toString() {
  final _this = this as ExamQuestionsState;
  return 'ExamQuestionsState(questionsState: ${_this.questionsState}, currentIndex: ${_this.currentIndex}, answers: ${_this.answers}, reamaningTime: ${_this.reamaningTime}, isSubmitting: ${_this.isSubmitting}, resultState: ${_this.resultState}, examId: ${_this.examId}, durationMinutes: ${_this.durationMinutes})';
}


}

/// @nodoc
abstract mixin class $ExamQuestionsStateCopyWith<$Res>  {
  factory $ExamQuestionsStateCopyWith(ExamQuestionsState value, $Res Function(ExamQuestionsState) _then) = _$ExamQuestionsStateCopyWithImpl;
@useResult
$Res call({
 BaseState<List<QuestionEntity>> questionsState, int currentIndex, Map<String, Set<String>> answers, int reamaningTime, bool isSubmitting, BaseState<ExamResultEntity> resultState, String examId, int durationMinutes
});




}
/// @nodoc
class _$ExamQuestionsStateCopyWithImpl<$Res>
    implements $ExamQuestionsStateCopyWith<$Res> {
  _$ExamQuestionsStateCopyWithImpl(this._self, this._then);

  final ExamQuestionsState _self;
  final $Res Function(ExamQuestionsState) _then;

/// Create a copy of ExamQuestionsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionsState = null,Object? currentIndex = null,Object? answers = null,Object? reamaningTime = null,Object? isSubmitting = null,Object? resultState = null,Object? examId = null,Object? durationMinutes = null,}) {
  return _then(ExamQuestionsState(
questionsState: null == questionsState ? _self.questionsState : questionsState // ignore: cast_nullable_to_non_nullable
as BaseState<List<QuestionEntity>>,currentIndex: null == currentIndex ? _self.currentIndex : currentIndex // ignore: cast_nullable_to_non_nullable
as int,answers: null == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as Map<String, Set<String>>,reamaningTime: null == reamaningTime ? _self.reamaningTime : reamaningTime // ignore: cast_nullable_to_non_nullable
as int,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,resultState: null == resultState ? _self.resultState : resultState // ignore: cast_nullable_to_non_nullable
as BaseState<ExamResultEntity>,examId: null == examId ? _self.examId : examId // ignore: cast_nullable_to_non_nullable
as String,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ExamQuestionsState].
extension ExamQuestionsStatePatterns on ExamQuestionsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamQuestionsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamQuestionsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamQuestionsState value)  $default,){
final _that = this;
switch (_that) {
case _ExamQuestionsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamQuestionsState value)?  $default,){
final _that = this;
switch (_that) {
case _ExamQuestionsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BaseState<List<QuestionEntity>> questionsState,  int currentIndex,  Map<String, Set<String>> answers,  int reamaningTime,  bool isSubmitting,  BaseState<ExamResultEntity> resultState,  String examId,  int durationMinutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamQuestionsState() when $default != null:
return $default(_that.questionsState,_that.currentIndex,_that.answers,_that.reamaningTime,_that.isSubmitting,_that.resultState,_that.examId,_that.durationMinutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BaseState<List<QuestionEntity>> questionsState,  int currentIndex,  Map<String, Set<String>> answers,  int reamaningTime,  bool isSubmitting,  BaseState<ExamResultEntity> resultState,  String examId,  int durationMinutes)  $default,) {final _that = this;
switch (_that) {
case _ExamQuestionsState():
return $default(_that.questionsState,_that.currentIndex,_that.answers,_that.reamaningTime,_that.isSubmitting,_that.resultState,_that.examId,_that.durationMinutes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BaseState<List<QuestionEntity>> questionsState,  int currentIndex,  Map<String, Set<String>> answers,  int reamaningTime,  bool isSubmitting,  BaseState<ExamResultEntity> resultState,  String examId,  int durationMinutes)?  $default,) {final _that = this;
switch (_that) {
case _ExamQuestionsState() when $default != null:
return $default(_that.questionsState,_that.currentIndex,_that.answers,_that.reamaningTime,_that.isSubmitting,_that.resultState,_that.examId,_that.durationMinutes);case _:
  return null;

}
}

}

/// @nodoc


class _ExamQuestionsState extends ExamQuestionsState {
  const _ExamQuestionsState({this.questionsState = const BaseState<List<QuestionEntity>>(), this.currentIndex = 0,  Map<String, Set<String>> answers = const {}, this.reamaningTime = 0, this.isSubmitting = false, this.resultState = const BaseState<ExamResultEntity>(), this.examId = "", this.durationMinutes = 0}): _answers = answers,super._();
  

@override@JsonKey() final  BaseState<List<QuestionEntity>> questionsState;
@override@JsonKey() final  int currentIndex;
 final  Map<String, Set<String>> _answers;
@override@JsonKey() Map<String, Set<String>> get answers {
  if (_answers is EqualUnmodifiableMapView) return _answers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_answers);
}

@override@JsonKey() final  int reamaningTime;
@override@JsonKey() final  bool isSubmitting;
@override@JsonKey() final  BaseState<ExamResultEntity> resultState;
@override@JsonKey() final  String examId;
@override@JsonKey() final  int durationMinutes;

/// Create a copy of ExamQuestionsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamQuestionsStateCopyWith<_ExamQuestionsState> get copyWith => __$ExamQuestionsStateCopyWithImpl<_ExamQuestionsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamQuestionsState&&(identical(other.questionsState, questionsState) || other.questionsState == questionsState)&&(identical(other.currentIndex, currentIndex) || other.currentIndex == currentIndex)&&const DeepCollectionEquality().equals(other.answers, _answers)&&(identical(other.reamaningTime, reamaningTime) || other.reamaningTime == reamaningTime)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.resultState, resultState) || other.resultState == resultState)&&(identical(other.examId, examId) || other.examId == examId)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,questionsState,currentIndex,const DeepCollectionEquality().hash(_answers),reamaningTime,isSubmitting,resultState,examId,durationMinutes);
}

@override
String toString() {
    return 'ExamQuestionsState(questionsState: $questionsState, currentIndex: $currentIndex, answers: $answers, reamaningTime: $reamaningTime, isSubmitting: $isSubmitting, resultState: $resultState, examId: $examId, durationMinutes: $durationMinutes)';
}


}

/// @nodoc
abstract mixin class _$ExamQuestionsStateCopyWith<$Res> implements $ExamQuestionsStateCopyWith<$Res> {
  factory _$ExamQuestionsStateCopyWith(_ExamQuestionsState value, $Res Function(_ExamQuestionsState) _then) = __$ExamQuestionsStateCopyWithImpl;
@override @useResult
$Res call({
 BaseState<List<QuestionEntity>> questionsState, int currentIndex, Map<String, Set<String>> answers, int reamaningTime, bool isSubmitting, BaseState<ExamResultEntity> resultState, String examId, int durationMinutes
});




}
/// @nodoc
class __$ExamQuestionsStateCopyWithImpl<$Res>
    implements _$ExamQuestionsStateCopyWith<$Res> {
  __$ExamQuestionsStateCopyWithImpl(this._self, this._then);

  final _ExamQuestionsState _self;
  final $Res Function(_ExamQuestionsState) _then;

/// Create a copy of ExamQuestionsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionsState = null,Object? currentIndex = null,Object? answers = null,Object? reamaningTime = null,Object? isSubmitting = null,Object? resultState = null,Object? examId = null,Object? durationMinutes = null,}) {
  return _then(_ExamQuestionsState(
questionsState: null == questionsState ? _self.questionsState : questionsState // ignore: cast_nullable_to_non_nullable
as BaseState<List<QuestionEntity>>,currentIndex: null == currentIndex ? _self.currentIndex : currentIndex // ignore: cast_nullable_to_non_nullable
as int,answers: null == answers ? _self._answers : answers // ignore: cast_nullable_to_non_nullable
as Map<String, Set<String>>,reamaningTime: null == reamaningTime ? _self.reamaningTime : reamaningTime // ignore: cast_nullable_to_non_nullable
as int,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,resultState: null == resultState ? _self.resultState : resultState // ignore: cast_nullable_to_non_nullable
as BaseState<ExamResultEntity>,examId: null == examId ? _self.examId : examId // ignore: cast_nullable_to_non_nullable
as String,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
