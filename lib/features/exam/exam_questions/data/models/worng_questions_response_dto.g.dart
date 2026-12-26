// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'worng_questions_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WrongQuestionsDto _$WrongQuestionsDtoFromJson(Map<String, dynamic> json) =>
    WrongQuestionsDto(
      id: json['QID'] as String,
      question: json['Question'] as String,
      inCorrectAnswer: json['inCorrectAnswer'] as String,
      correctAnswer: json['correctAnswer'] as String,
    );

Map<String, dynamic> _$WrongQuestionsDtoToJson(WrongQuestionsDto instance) =>
    <String, dynamic>{
      'QID': instance.id,
      'Question': instance.question,
      'inCorrectAnswer': instance.inCorrectAnswer,
      'correctAnswer': instance.correctAnswer,
    };
