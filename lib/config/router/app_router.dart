import 'package:examy_app/config/di/di.dart';
import 'package:examy_app/config/router/app_routes.dart';
import 'package:examy_app/features/auth/forget_password/presentation/cubit/forget_password_cubit/forget_password_view_model.dart';
import 'package:examy_app/features/auth/forget_password/presentation/cubit/reset_code_cubit/reset_code_view_model.dart';
import 'package:examy_app/features/auth/forget_password/presentation/cubit/reset_password_cubit/reset_password_view_model.dart';
import 'package:examy_app/features/auth/forget_password/presentation/screens/forget_password_screen.dart';
import 'package:examy_app/features/auth/forget_password/presentation/screens/reset_code_screen.dart';
import 'package:examy_app/features/auth/forget_password/presentation/screens/reset_password_screen.dart';
import 'package:examy_app/features/auth/sign_in/presentation/cubit/sign_in_cubit/sign_in_view_model.dart';
import 'package:examy_app/features/auth/sign_in/presentation/screens/sign_in_screen.dart';
import 'package:examy_app/features/auth/sign_up/presentation/cubit/sign_up_cubit/sign_up_view_model.dart';
import 'package:examy_app/features/auth/sign_up/presentation/screens/sign_up_screen.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/exam_score_args.dart';
import 'package:examy_app/features/exam/exam_questions/presentation/cubit/exam_questions_view_model.dart';
import 'package:examy_app/features/exam/exam_questions/presentation/screens/exam_questions_screen.dart';
import 'package:examy_app/features/exam/exam_questions/presentation/screens/exam_score_screen.dart';
import 'package:examy_app/features/exam/exam_results/presentation/cubit/results_view_model.dart';
import 'package:examy_app/features/exam/exam_results/presentation/screens/exam_answers_screen.dart';
import 'package:examy_app/features/exam/exam_results/presentation/screens/results_screen.dart';
import 'package:examy_app/features/home/domain/entities/subject_entity.dart';
import 'package:examy_app/features/home/presentation/exams_cubit/exams_intent.dart';
import 'package:examy_app/features/home/presentation/exams_cubit/exams_view_model.dart';
import 'package:examy_app/features/home/presentation/screens/exam_start_screen.dart';
import 'package:examy_app/features/home/presentation/screens/exams_screen.dart';
import 'package:examy_app/features/home/presentation/screens/home_screen.dart';
import 'package:examy_app/features/home/presentation/subjects_cubit/subjects_view_model.dart';
import 'package:examy_app/features/profile_tap/presentation/views/change_password_view.dart';
import 'package:examy_app/features/profile_tap/presentation/views/profile_view.dart';
import 'package:examy_app/splash_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  debugLogDiagnostics: true,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      name: 'splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: AppRoutes.signIn,
      name: 'signIn',
      builder: (context, state) => BlocProvider(
        create: (context) => getIt<SignInViewModel>(),
        child: const SignInScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.signUp,
      name: 'signUp',
      builder: (context, state) => BlocProvider(
        create: (context) => getIt<SignUpViewModel>(),
        child: const SignUpScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.forgetPassword,
      name: 'forgetPassword',
      builder: (context, state) => BlocProvider(
        create: (context) => getIt<ForgetPasswordViewModel>(),
        child: const ForgetPasswordScreen(),
      ),
    ),

    GoRoute(
      path: AppRoutes.emailVerification,
      name: 'emailVerification',
      builder: (context, state) {
        final email = state.pathParameters['email']!;
        return BlocProvider(
          create: (context) => getIt<ResetCodeViewModel>(),
          child: ResetCodeScreen(email: email),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.resetPassword,
      name: 'resetPassword',
      builder: (context, state) {
        final email = state.pathParameters['email']!;
        return BlocProvider(
          create: (context) => getIt<ResetPasswordViewModel>(),
          child: ResetPasswordScreen(email: email),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.changePassword,
      name: 'changePassword',
      builder: (context, state) => const ChangePasswordView(),
    ),
    GoRoute(
      path: AppRoutes.profile,
      name: 'profile',
      builder: (context, state) => const ProfileView(),
    ),
    GoRoute(
      path: AppRoutes.home,
      name: 'home',
      builder: (context, state) => BlocProvider(
        create: (context) => getIt<SubjectsViewModel>()..getSubjects(),
        child: const HomeScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.exams,
      name: 'exams',
      builder: (context, state) {
        final subject = state.extra as SubjectEntity?;
        return BlocProvider(
          create: (context) {
            final viewModel = getIt<ExamsViewModel>();
            if (subject != null) viewModel.handleIntent(LoadExams(subject));
            return viewModel;
          },
          child: const ExamsScreen(),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.examStart,
      name: 'examStart',
      builder: (context, state) => const ExamStartScreen(),
    ),

    GoRoute(
      path: '${AppRoutes.examQuestions}/:examId',
      name: 'examQuestions',
      builder: (context, state) {
        final examId = state.pathParameters['examId']!;
        final duration = state.extra as int? ?? 1;
        return BlocProvider(
          create: (context) =>
              getIt<ExamQuestionsViewModel>()..startExam(examId, duration),
          child: const ExamQuestionsScreen(),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.examScore,
      name: 'examScore',
      builder: (context, state) {
        final args = state.extra as ExamScoreArgs?;
        if (args == null) {
          return const Scaffold(body: Center(child: Text('No result to show')));
        }
        return ExamScoreScreen(args: args);
      },
    ),

    GoRoute(
      path: AppRoutes.examAnswers,
      name: 'examAnswers',
      builder: (context, state) =>
          ExamAnswersScreen(resultKey: state.extra as int?),
    ),
    GoRoute(
      path: AppRoutes.results,
      name: 'results',
      builder: (context, state) => BlocProvider(
        create: (context) => getIt<ResultsViewModel>()..load(),
        child: const ResultsScreen(),
      ),
    ),
  ],

  errorBuilder: (context, state) =>
      Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
);
