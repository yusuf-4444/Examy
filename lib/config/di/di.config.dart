// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:hive_ce_flutter/hive_flutter.dart' as _i919;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/auth/forget_password/api/api_client/api_client.dart'
    as _i559;
import '../../features/auth/forget_password/api/data_source/forget_password_remote_data_source_impl.dart'
    as _i159;
import '../../features/auth/forget_password/data/data_source/forget_password_remote_data_source.dart'
    as _i951;
import '../../features/auth/forget_password/data/repo/forget_password_repo_impl.dart'
    as _i610;
import '../../features/auth/forget_password/domain/repo/forget_password_repo.dart'
    as _i484;
import '../../features/auth/forget_password/domain/usecase/forget_password_usecase.dart'
    as _i930;
import '../../features/auth/forget_password/domain/usecase/reset_code_usecase.dart'
    as _i467;
import '../../features/auth/forget_password/domain/usecase/reset_password_usecase.dart'
    as _i383;
import '../../features/auth/forget_password/presentation/cubit/forget_password_cubit/forget_password_view_model.dart'
    as _i902;
import '../../features/auth/forget_password/presentation/cubit/reset_code_cubit/reset_code_view_model.dart'
    as _i425;
import '../../features/auth/forget_password/presentation/cubit/reset_password_cubit/reset_password_view_model.dart'
    as _i619;
import '../../features/auth/logout/api/api_client/logout_api_client.dart'
    as _i303;
import '../../features/auth/logout/api/data_source/logout_remote_data_source_impl.dart'
    as _i859;
import '../../features/auth/logout/data/data_source/logout_remote_data_source.dart'
    as _i513;
import '../../features/auth/logout/data/repo/logout_repo_impl.dart' as _i541;
import '../../features/auth/logout/domain/repo/logout_repo.dart' as _i329;
import '../../features/auth/logout/domain/usecase/logout_usecase.dart' as _i78;
import '../../features/auth/logout/presentation/cubit/logout_cubit/logout_view_model.dart'
    as _i801;
import '../../features/auth/sign_in/api/api_client/sign_in_api_client.dart'
    as _i37;
import '../../features/auth/sign_in/api/data_source/sign_in_remote_data_source_impl.dart'
    as _i65;
import '../../features/auth/sign_in/data/data_source/sign_in_remote_data_source.dart'
    as _i820;
import '../../features/auth/sign_in/data/repo/sign_in_repo_impl.dart' as _i218;
import '../../features/auth/sign_in/domain/repo/sign_in_repo.dart' as _i305;
import '../../features/auth/sign_in/domain/usecase/sign_in_usecase.dart'
    as _i461;
import '../../features/auth/sign_in/presentation/cubit/sign_in_cubit/sign_in_view_model.dart'
    as _i1022;
import '../../features/auth/sign_up/api/api_client/sign_up_api_client.dart'
    as _i429;
import '../../features/auth/sign_up/api/data_source/sign_up_remote_data_source_impl.dart'
    as _i766;
import '../../features/auth/sign_up/data/data_source/sign_up_remote_data_source.dart'
    as _i29;
import '../../features/auth/sign_up/data/repo/sign_up_repo_impl.dart' as _i150;
import '../../features/auth/sign_up/domain/repo/sign_up_repo.dart' as _i871;
import '../../features/auth/sign_up/domain/usecase/sign_up_usecase.dart'
    as _i775;
import '../../features/auth/sign_up/presentation/cubit/sign_up_cubit/sign_up_view_model.dart'
    as _i360;
import '../../features/exam/exam_questions/api/api_client/exam_questions_api_client.dart'
    as _i891;
import '../../features/exam/exam_questions/api/data_source/check_answers_remote_data_source_impl.dart'
    as _i261;
import '../../features/exam/exam_questions/api/data_source/exam_questions_remote_data_source_impl.dart'
    as _i14;
import '../../features/exam/exam_questions/data/data_source/check_answers_remote_data_source.dart'
    as _i475;
import '../../features/exam/exam_questions/data/data_source/exam_questions_remote_data_source.dart'
    as _i309;
import '../../features/exam/exam_questions/data/repo/exam_questions_repo_impl.dart'
    as _i557;
import '../../features/exam/exam_questions/domain/repo/exam_questions_repo.dart'
    as _i409;
import '../../features/exam/exam_questions/domain/usecase/check_answers_usecase.dart'
    as _i533;
import '../../features/exam/exam_questions/domain/usecase/exam_questions_usecase.dart'
    as _i476;
import '../../features/exam/exam_questions/presentation/cubit/exam_questions_view_model.dart'
    as _i334;
import '../../features/exam/exam_results/data/data_source.dart/exam_results_local_data_source.dart'
    as _i700;
import '../../features/exam/exam_results/data/data_source.dart/exam_results_local_data_source_impl.dart'
    as _i203;
import '../../features/exam/exam_results/data/models/exam_result_hive_model.dart'
    as _i166;
import '../../features/exam/exam_results/data/repo/exam_results_repo_impl.dart'
    as _i331;
import '../../features/exam/exam_results/domain/repo/exam_results_repo.dart'
    as _i28;
import '../../features/exam/exam_results/domain/usecase/exam_results_usecae.dart'
    as _i583;
import '../../features/exam/exam_results/presentation/cubit/results_view_model.dart'
    as _i706;
import '../../features/home/api/api_client/exams_api_client.dart' as _i834;
import '../../features/home/api/api_client/subjects_api_client.dart' as _i349;
import '../../features/home/api/data_source/exams_remote_data_source_impl.dart'
    as _i566;
import '../../features/home/api/data_source/subjects_remote_data_source_impl.dart'
    as _i290;
import '../../features/home/data/data_source/exams_remote_data_source.dart'
    as _i572;
import '../../features/home/data/data_source/subjects_remote_data_source.dart'
    as _i460;
import '../../features/home/data/repo/exams_repo_impl.dart' as _i555;
import '../../features/home/data/repo/subjects_repo_impl.dart' as _i64;
import '../../features/home/domain/repo/exams_repo.dart' as _i768;
import '../../features/home/domain/repo/subjects_repo.dart' as _i715;
import '../../features/home/domain/usecase/get_exams_usecase.dart' as _i97;
import '../../features/home/domain/usecase/get_subjects_usecase.dart' as _i1011;
import '../../features/home/presentation/exams_cubit/exams_view_model.dart'
    as _i362;
import '../../features/home/presentation/subjects_cubit/subjects_view_model.dart'
    as _i263;
import '../../features/profile_tap/api/api_client/profile_api_client.dart'
    as _i745;
import '../../features/profile_tap/api/data_srource/remote_datasource/profile_remote_datasource_impl.dart'
    as _i631;
import '../../features/profile_tap/data/data_source/profile_remote_data_source/profile_remote_data_source_contract.dart'
    as _i298;
import '../../features/profile_tap/data/repos/profile_repo_impl.dart' as _i19;
import '../../features/profile_tap/domain/repos/profile_repo_contract.dart'
    as _i306;
import '../../features/profile_tap/domain/use_cases/change_passowrd_usecase.dart'
    as _i69;
import '../../features/profile_tap/domain/use_cases/get_user_info_usecase.dart'
    as _i816;
import '../../features/profile_tap/domain/use_cases/update_user_info_use_case.dart'
    as _i457;
import '../../features/profile_tap/presentation/view_models/profile_cubit/profile_cubit.dart'
    as _i44;
import '../dio_module/auth_interceptor.dart' as _i815;
import '../dio_module/dio_module.dart' as _i773;
import '../dio_module/logger_interceptor.dart' as _i754;
import '../services/session_manager.dart' as _i118;
import '../services/storage_module.dart' as _i112;
import '../services/token_service.dart' as _i227;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final storageModule = _$StorageModule();
    final dioModule = _$DioModule();
    gh.singleton<_i754.LoggerInterceptor>(() => _i754.LoggerInterceptor());
    gh.singleton<_i118.SessionManager>(
      () => _i118.SessionManager(),
      dispose: (i) => i.dispose(),
    );
    gh.singleton<_i558.FlutterSecureStorage>(() => storageModule.secureStorage);
    gh.singleton<_i227.TokenService>(
      () => _i227.TokenService(gh<_i558.FlutterSecureStorage>()),
    );
    gh.singleton<_i815.AuthInterceptor>(
      () => _i815.AuthInterceptor(
        gh<_i227.TokenService>(),
        gh<_i118.SessionManager>(),
      ),
    );
    gh.lazySingleton<_i700.ExamResultsLocalDataSource>(
      () => _i203.ExamResultsLocalDataSourceImpl(
        gh<_i919.Box<_i166.ExamResultHiveModel>>(),
      ),
    );
    gh.lazySingleton<_i28.ExamResultsRepo>(
      () => _i331.ExamResultsRepoImpl(gh<_i700.ExamResultsLocalDataSource>()),
    );
    gh.singleton<_i361.Dio>(
      () => dioModule.dio(
        gh<_i815.AuthInterceptor>(),
        gh<_i754.LoggerInterceptor>(),
      ),
    );
    gh.factory<_i583.ExamResultsUsecase>(
      () => _i583.ExamResultsUsecase(gh<_i28.ExamResultsRepo>()),
    );
    gh.factory<_i706.ResultsViewModel>(
      () => _i706.ResultsViewModel(gh<_i583.ExamResultsUsecase>()),
    );
    gh.lazySingleton<_i559.ForgetPasswordClient>(
      () => _i559.ForgetPasswordClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i303.LogoutApiClient>(
      () => _i303.LogoutApiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i891.ExamQuestionsApiClient>(
      () => _i891.ExamQuestionsApiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i834.ExamsApiClient>(
      () => _i834.ExamsApiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i349.SubjectsApiClient>(
      () => _i349.SubjectsApiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i745.ProfileApiClient>(
      () => _i745.ProfileApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i37.SignInApiClient>(
      () => _i37.SignInApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i429.SignUpApiClient>(
      () => _i429.SignUpApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i29.SignUpRemoteDataSource>(
      () => _i766.SignUpRemoteDataSourceImpl(
        signUpApiClient: gh<_i429.SignUpApiClient>(),
      ),
    );
    gh.lazySingleton<_i475.CheckAnswersRemoteDataSource>(
      () => _i261.CheckAnswersRemoteDataSourceImpl(
        examQuestionsApiClient: gh<_i891.ExamQuestionsApiClient>(),
      ),
    );
    gh.factory<_i572.ExamsRemoteDataSource>(
      () => _i566.ExamsRemoteDataSourceImpl(gh<_i834.ExamsApiClient>()),
    );
    gh.factory<_i460.SubjectsRemoteDataSource>(
      () => _i290.SubjectsRemoteDataSourceImpl(gh<_i349.SubjectsApiClient>()),
    );
    gh.factory<_i513.LogoutRemoteDataSource>(
      () => _i859.LogoutRemoteDataSourceImpl(gh<_i303.LogoutApiClient>()),
    );
    gh.factory<_i298.ProfileRemoteDataSourceContract>(
      () => _i631.ProfileRemoteDatasourceImpl(gh<_i745.ProfileApiClient>()),
    );
    gh.lazySingleton<_i951.ForgetPasswordRemoteDataSource>(
      () => _i159.ForgetPasswordRemoteDataSourceImpl(
        forgetPasswordClient: gh<_i559.ForgetPasswordClient>(),
      ),
    );
    gh.factory<_i329.LogoutRepo>(
      () => _i541.LogoutRepoImpl(
        gh<_i513.LogoutRemoteDataSource>(),
        gh<_i227.TokenService>(),
        gh<_i815.AuthInterceptor>(),
      ),
    );
    gh.factory<_i768.ExamsRepo>(
      () => _i555.ExamsRepoImpl(gh<_i572.ExamsRemoteDataSource>()),
    );
    gh.factory<_i78.LogoutUsecase>(
      () => _i78.LogoutUsecase(gh<_i329.LogoutRepo>()),
    );
    gh.lazySingleton<_i484.ForgetPasswordRepo>(
      () => _i610.ForgetPasswordRepoImpl(
        remoteDataSource: gh<_i951.ForgetPasswordRemoteDataSource>(),
      ),
    );
    gh.factory<_i715.SubjectsRepo>(
      () => _i64.SubjectsRepoImpl(gh<_i460.SubjectsRemoteDataSource>()),
    );
    gh.factory<_i383.ResetPasswordUsecase>(
      () => _i383.ResetPasswordUsecase(gh<_i484.ForgetPasswordRepo>()),
    );
    gh.factory<_i820.SignInRemoteDataSource>(
      () => _i65.SignInRemoteDataSourceImpl(
        signInApiClient: gh<_i37.SignInApiClient>(),
      ),
    );
    gh.factory<_i871.SignUpRepo>(
      () => _i150.SignUpRepoImpl(
        remoteDataSource: gh<_i29.SignUpRemoteDataSource>(),
        tokenService: gh<_i227.TokenService>(),
        authInterceptor: gh<_i815.AuthInterceptor>(),
      ),
    );
    gh.factory<_i97.GetExamsUsecase>(
      () => _i97.GetExamsUsecase(gh<_i768.ExamsRepo>()),
    );
    gh.factory<_i305.SignInRepo>(
      () => _i218.SignInRepoImpl(
        remoteDataSource: gh<_i820.SignInRemoteDataSource>(),
        tokenService: gh<_i227.TokenService>(),
        authInterceptor: gh<_i815.AuthInterceptor>(),
      ),
    );
    gh.factory<_i461.SignInUsecase>(
      () => _i461.SignInUsecase(signInRepo: gh<_i305.SignInRepo>()),
    );
    gh.lazySingleton<_i309.ExamQuestionsRemoteDataSource>(
      () => _i14.ExamQuestionsRemoteDataSourceImpl(
        gh<_i891.ExamQuestionsApiClient>(),
      ),
    );
    gh.factory<_i306.ProfileRepoContract>(
      () => _i19.ProfileRepoImpl(
        gh<_i298.ProfileRemoteDataSourceContract>(),
        gh<_i227.TokenService>(),
        gh<_i815.AuthInterceptor>(),
      ),
    );
    gh.factory<_i467.ResetCodeUsecase>(
      () =>
          _i467.ResetCodeUsecase(resetCodeRepo: gh<_i484.ForgetPasswordRepo>()),
    );
    gh.factory<_i619.ResetPasswordViewModel>(
      () => _i619.ResetPasswordViewModel(
        resetPasswordUsecase: gh<_i383.ResetPasswordUsecase>(),
      ),
    );
    gh.factory<_i801.LogoutViewModel>(
      () => _i801.LogoutViewModel(gh<_i78.LogoutUsecase>()),
    );
    gh.factory<_i1011.GetSubjectsUsecase>(
      () => _i1011.GetSubjectsUsecase(subjectsRepo: gh<_i715.SubjectsRepo>()),
    );
    gh.factory<_i930.ForgetPasswordUsecase>(
      () => _i930.ForgetPasswordUsecase(
        forgetPasswordRepo: gh<_i484.ForgetPasswordRepo>(),
      ),
    );
    gh.factory<_i425.ResetCodeViewModel>(
      () => _i425.ResetCodeViewModel(
        gh<_i467.ResetCodeUsecase>(),
        gh<_i930.ForgetPasswordUsecase>(),
      ),
    );
    gh.factory<_i69.ChangePassowrdUsecase>(
      () => _i69.ChangePassowrdUsecase(gh<_i306.ProfileRepoContract>()),
    );
    gh.factory<_i816.GetUserInfoUsecase>(
      () => _i816.GetUserInfoUsecase(gh<_i306.ProfileRepoContract>()),
    );
    gh.factory<_i457.UpdateUserInfoUsecase>(
      () => _i457.UpdateUserInfoUsecase(gh<_i306.ProfileRepoContract>()),
    );
    gh.factory<_i44.ProfileCubit>(
      () => _i44.ProfileCubit(
        gh<_i69.ChangePassowrdUsecase>(),
        gh<_i816.GetUserInfoUsecase>(),
        gh<_i457.UpdateUserInfoUsecase>(),
      ),
    );
    gh.lazySingleton<_i409.ExamQuestionsRepo>(
      () => _i557.ExamQuestionsRepoImpl(
        examQuestionsRemoteDataSource:
            gh<_i309.ExamQuestionsRemoteDataSource>(),
        checkAnswersRemoteDataSource: gh<_i475.CheckAnswersRemoteDataSource>(),
      ),
    );
    gh.factory<_i263.SubjectsViewModel>(
      () => _i263.SubjectsViewModel(gh<_i1011.GetSubjectsUsecase>()),
    );
    gh.factory<_i362.ExamsViewModel>(
      () => _i362.ExamsViewModel(gh<_i97.GetExamsUsecase>()),
    );
    gh.factory<_i775.SignUpUsecase>(
      () => _i775.SignUpUsecase(signUpRepo: gh<_i871.SignUpRepo>()),
    );
    gh.factory<_i1022.SignInViewModel>(
      () => _i1022.SignInViewModel(signInUsecase: gh<_i461.SignInUsecase>()),
    );
    gh.factory<_i902.ForgetPasswordViewModel>(
      () => _i902.ForgetPasswordViewModel(
        forgetPasswordUsecase: gh<_i930.ForgetPasswordUsecase>(),
      ),
    );
    gh.factory<_i533.CheckAnswersUsecase>(
      () => _i533.CheckAnswersUsecase(gh<_i409.ExamQuestionsRepo>()),
    );
    gh.factory<_i476.ExamQuestionsUsecase>(
      () => _i476.ExamQuestionsUsecase(gh<_i409.ExamQuestionsRepo>()),
    );
    gh.factory<_i360.SignUpViewModel>(
      () => _i360.SignUpViewModel(signUpUsecase: gh<_i775.SignUpUsecase>()),
    );
    gh.factory<_i334.ExamQuestionsViewModel>(
      () => _i334.ExamQuestionsViewModel(
        gh<_i476.ExamQuestionsUsecase>(),
        gh<_i533.CheckAnswersUsecase>(),
        gh<_i583.ExamResultsUsecase>(),
      ),
    );
    return this;
  }
}

class _$StorageModule extends _i112.StorageModule {}

class _$DioModule extends _i773.DioModule {}
