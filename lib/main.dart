import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'config/bloc_observer/app_bloc_observer.dart';
import 'config/di/di.dart';
import 'config/dio_module/auth_interceptor.dart';
import 'config/services/token_service.dart';
import 'examy_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = AppBlocObserver();
  await configureDependencies();
  _restoreSession();

  runApp(const ExamyApp());
}

Future<void> _restoreSession() async {
  await getIt<TokenService>().saveToken(
    'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjZiMDJkN2UyMjQ4OGZlNjhjZTlkMWYxNyIsInJvbGUiOiJ1c2VyIiwiaWF0IjoxNzk1ODc1NzkwfQ.F2ZG1E2ErNl1eItK3xg2wxbT07pkbIT6qv0hyyJUp9M',
  );

  final token = await getIt<TokenService>().getToken();
  if (token != null && token.isNotEmpty) {
    getIt<AuthInterceptor>().setToken(token);
  }
}
