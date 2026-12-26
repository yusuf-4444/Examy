import 'package:examy_app/core/constants/cache_constants.dart';
import 'package:examy_app/hive_registrar.g.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

import '../../features/exam/exam_results/data/models/exam_result_hive_model.dart';

class HiveModule {
  static Future<void> init(GetIt getIt) async {
    await Hive.initFlutter();
    Hive.registerAdapters();

    final examResultsBox = await Hive.openBox<ExamResultHiveModel>(
      StorageKeys.examResultsBox,
    );

    getIt.registerSingleton<Box<ExamResultHiveModel>>(examResultsBox);
  }
}
