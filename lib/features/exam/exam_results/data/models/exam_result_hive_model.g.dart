// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exam_result_hive_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ExamResultHiveModelAdapter extends TypeAdapter<ExamResultHiveModel> {
  @override
  final typeId = 0;

  @override
  ExamResultHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ExamResultHiveModel(
      examId: fields[0] as String,
      examTitle: fields[1] as String,
      subjectName: fields[2] as String,
      durationMinutes: (fields[3] as num).toInt(),
      correct: (fields[4] as num).toInt(),
      wrong: (fields[5] as num).toInt(),
      percentage: (fields[6] as num).toDouble(),
      createdAt: fields[7] as DateTime,
      questionResults: (fields[8] as List).cast<QuestionResultHiveModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, ExamResultHiveModel obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.examId)
      ..writeByte(1)
      ..write(obj.examTitle)
      ..writeByte(2)
      ..write(obj.subjectName)
      ..writeByte(3)
      ..write(obj.durationMinutes)
      ..writeByte(4)
      ..write(obj.correct)
      ..writeByte(5)
      ..write(obj.wrong)
      ..writeByte(6)
      ..write(obj.percentage)
      ..writeByte(7)
      ..write(obj.createdAt)
      ..writeByte(8)
      ..write(obj.questionResults);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ExamResultHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
