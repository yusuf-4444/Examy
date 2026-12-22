import 'package:equatable/equatable.dart';

class ExamEntity extends Equatable {
  const ExamEntity({
    required this.id,
    required this.title,
    required this.duration,
    required this.subjectId,
    required this.numberOfQuestions,
    required this.active,
    this.createdAt,
  });

  final String id;
  final String title;
  final int duration;
  final String subjectId;
  final int numberOfQuestions;
  final bool active;
  final DateTime? createdAt;

  @override
  List<Object?> get props => [
    id,
    title,
    duration,
    subjectId,
    numberOfQuestions,
    active,
    createdAt,
  ];
}
