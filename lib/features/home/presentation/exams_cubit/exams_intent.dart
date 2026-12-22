import 'package:examy_app/features/home/domain/entities/subject_entity.dart';

sealed class ExamsIntent {
  const ExamsIntent();
}

class LoadExams extends ExamsIntent {
  final SubjectEntity subject;

  const LoadExams(this.subject);
}

class RetryExams extends ExamsIntent {
  const RetryExams();
}
