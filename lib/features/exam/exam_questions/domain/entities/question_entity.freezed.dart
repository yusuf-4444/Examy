// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QuestionEntity {

 String get id; String get text; QuestionType get type; List<AnswerEntity> get answers; String? get titleName; String? get subjectTitle;
/// Create a copy of QuestionEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionEntityCopyWith<QuestionEntity> get copyWith => _$QuestionEntityCopyWithImpl<QuestionEntity>(this as QuestionEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as QuestionEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.type, _this.type) || other.type == _this.type)&&const DeepCollectionEquality().equals(other.answers, _this.answers)&&(identical(other.titleName, _this.titleName) || other.titleName == _this.titleName)&&(identical(other.subjectTitle, _this.subjectTitle) || other.subjectTitle == _this.subjectTitle));
}


@override
int get hashCode {
  final _this = this as QuestionEntity;
  return Object.hash(runtimeType,_this.id,_this.text,_this.type,const DeepCollectionEquality().hash(_this.answers),_this.titleName,_this.subjectTitle);
}

@override
String toString() {
  final _this = this as QuestionEntity;
  return 'QuestionEntity(id: ${_this.id}, text: ${_this.text}, type: ${_this.type}, answers: ${_this.answers}, titleName: ${_this.titleName}, subjectTitle: ${_this.subjectTitle})';
}


}

/// @nodoc
abstract mixin class $QuestionEntityCopyWith<$Res>  {
  factory $QuestionEntityCopyWith(QuestionEntity value, $Res Function(QuestionEntity) _then) = _$QuestionEntityCopyWithImpl;
@useResult
$Res call({
 String id, String text, QuestionType type, List<AnswerEntity> answers, String? titleName, String? subjectTitle
});




}
/// @nodoc
class _$QuestionEntityCopyWithImpl<$Res>
    implements $QuestionEntityCopyWith<$Res> {
  _$QuestionEntityCopyWithImpl(this._self, this._then);

  final QuestionEntity _self;
  final $Res Function(QuestionEntity) _then;

/// Create a copy of QuestionEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? text = null,Object? type = null,Object? answers = null,Object? titleName = freezed,Object? subjectTitle = freezed,}) {
  return _then(QuestionEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as QuestionType,answers: null == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as List<AnswerEntity>,titleName: freezed == titleName ? _self.titleName : titleName // ignore: cast_nullable_to_non_nullable
as String?,subjectTitle: freezed == subjectTitle ? _self.subjectTitle : subjectTitle // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestionEntity].
extension QuestionEntityPatterns on QuestionEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionEntity value)  $default,){
final _that = this;
switch (_that) {
case _QuestionEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionEntity value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String text,  QuestionType type,  List<AnswerEntity> answers,  String? titleName,  String? subjectTitle)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionEntity() when $default != null:
return $default(_that.id,_that.text,_that.type,_that.answers,_that.titleName,_that.subjectTitle);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String text,  QuestionType type,  List<AnswerEntity> answers,  String? titleName,  String? subjectTitle)  $default,) {final _that = this;
switch (_that) {
case _QuestionEntity():
return $default(_that.id,_that.text,_that.type,_that.answers,_that.titleName,_that.subjectTitle);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String text,  QuestionType type,  List<AnswerEntity> answers,  String? titleName,  String? subjectTitle)?  $default,) {final _that = this;
switch (_that) {
case _QuestionEntity() when $default != null:
return $default(_that.id,_that.text,_that.type,_that.answers,_that.titleName,_that.subjectTitle);case _:
  return null;

}
}

}

/// @nodoc


class _QuestionEntity implements QuestionEntity {
  const _QuestionEntity({required this.id, required this.text, required this.type, required  List<AnswerEntity> answers, this.titleName, this.subjectTitle}): _answers = answers;
  

@override final  String id;
@override final  String text;
@override final  QuestionType type;
 final  List<AnswerEntity> _answers;
@override List<AnswerEntity> get answers {
  if (_answers is EqualUnmodifiableListView) return _answers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_answers);
}

@override final  String? titleName;
@override final  String? subjectTitle;

/// Create a copy of QuestionEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionEntityCopyWith<_QuestionEntity> get copyWith => __$QuestionEntityCopyWithImpl<_QuestionEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.answers, _answers)&&(identical(other.titleName, titleName) || other.titleName == titleName)&&(identical(other.subjectTitle, subjectTitle) || other.subjectTitle == subjectTitle));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,text,type,const DeepCollectionEquality().hash(_answers),titleName,subjectTitle);
}

@override
String toString() {
    return 'QuestionEntity(id: $id, text: $text, type: $type, answers: $answers, titleName: $titleName, subjectTitle: $subjectTitle)';
}


}

/// @nodoc
abstract mixin class _$QuestionEntityCopyWith<$Res> implements $QuestionEntityCopyWith<$Res> {
  factory _$QuestionEntityCopyWith(_QuestionEntity value, $Res Function(_QuestionEntity) _then) = __$QuestionEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String text, QuestionType type, List<AnswerEntity> answers, String? titleName, String? subjectTitle
});




}
/// @nodoc
class __$QuestionEntityCopyWithImpl<$Res>
    implements _$QuestionEntityCopyWith<$Res> {
  __$QuestionEntityCopyWithImpl(this._self, this._then);

  final _QuestionEntity _self;
  final $Res Function(_QuestionEntity) _then;

/// Create a copy of QuestionEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? text = null,Object? type = null,Object? answers = null,Object? titleName = freezed,Object? subjectTitle = freezed,}) {
  return _then(_QuestionEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as QuestionType,answers: null == answers ? _self._answers : answers // ignore: cast_nullable_to_non_nullable
as List<AnswerEntity>,titleName: freezed == titleName ? _self.titleName : titleName // ignore: cast_nullable_to_non_nullable
as String?,subjectTitle: freezed == subjectTitle ? _self.subjectTitle : subjectTitle // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
