// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_result_hive_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class QuestionResultHiveModelAdapter
    extends TypeAdapter<QuestionResultHiveModel> {
  @override
  final typeId = 1;

  @override
  QuestionResultHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return QuestionResultHiveModel(
      questionId: fields[0] as String,
      questionText: fields[1] as String,
      correctAnswer: fields[2] as String,
      userAnswer: fields[3] as String,
      isCorrect: fields[4] as bool,
      answerTexts: (fields[5] as Map).cast<String, String>(),
    );
  }

  @override
  void write(BinaryWriter writer, QuestionResultHiveModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.questionId)
      ..writeByte(1)
      ..write(obj.questionText)
      ..writeByte(2)
      ..write(obj.correctAnswer)
      ..writeByte(3)
      ..write(obj.userAnswer)
      ..writeByte(4)
      ..write(obj.isCorrect)
      ..writeByte(5)
      ..write(obj.answerTexts);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuestionResultHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
