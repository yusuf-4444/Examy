import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:examy_app/config/dio_module/auth_interceptor.dart';
import 'package:examy_app/config/services/session_manager.dart';
import 'package:examy_app/config/services/token_service.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeTokenService extends TokenService {
  _FakeTokenService(this.token) : super(const FlutterSecureStorage());

  String? token;
  int deleteCalls = 0;

  @override
  Future<String?> getToken() async => token;

  @override
  Future<void> deleteToken() async {
    deleteCalls++;
    token = null;
  }
}

class _StatusAdapter implements HttpClientAdapter {
  _StatusAdapter(this.statusCode);

  final int statusCode;
  final List<RequestOptions> seen = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    seen.add(options);
    return ResponseBody.fromString(
      '{"message":"unauthorized"}',
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  late _FakeTokenService tokenService;
  late SessionManager sessionManager;
  late AuthInterceptor interceptor;
  late _StatusAdapter adapter;
  late Dio dio;
  late List<String> events;

  setUp(() {
    tokenService = _FakeTokenService('saved-token');
    sessionManager = SessionManager();
    interceptor = AuthInterceptor(tokenService, sessionManager);
    adapter = _StatusAdapter(401);
    dio = Dio(BaseOptions(baseUrl: 'https://exam.elevateegy.com'))
      ..httpClientAdapter = adapter
      ..interceptors.add(interceptor);
    events = [];
    sessionManager.sessionExpiredStream.listen(events.add);
  });

  Future<void> fire(String path) async {
    try {
      await dio.get<dynamic>(path);
    } on DioException {
      // every call in these tests is a failure; that is the point
    }
  }

  test('the token really travels in the token header', () async {
    await fire('/api/v1/subjects');
    expect(adapter.seen.single.headers['token'], 'saved-token');
  });

  test('401 on a token request clears the token and emits once', () async {
    await fire('/api/v1/subjects');
    await Future<void>.delayed(Duration.zero);
    expect(tokenService.deleteCalls, 1);
    expect(tokenService.token, isNull);
    expect(events.length, 1);
  });

  test('a burst of parallel 401s ends the session once', () async {
    await Future.wait([
      fire('/api/v1/subjects'),
      fire('/api/v1/exams'),
      fire('/api/v1/auth/profileData'),
    ]);
    await Future<void>.delayed(Duration.zero);
    expect(tokenService.deleteCalls, 1);
    expect(events.length, 1);
  });

  test('401 from the sign-in call keeps its own error handling', () async {
    await fire('/api/v1/auth/signin');
    await Future<void>.delayed(Duration.zero);
    expect(adapter.seen.single.headers['token'], 'saved-token');
    expect(tokenService.deleteCalls, 0);
    expect(events, isEmpty);
  });

  test('401 from sign up / forget / verify / reset is not a dead session',
      () async {
    for (final path in [
      '/api/v1/auth/signup',
      '/api/v1/auth/forgotPassword',
      '/api/v1/auth/verifyResetCode',
      '/api/v1/auth/resetPassword',
    ]) {
      await fire(path);
    }
    await Future<void>.delayed(Duration.zero);
    expect(tokenService.deleteCalls, 0);
    expect(events, isEmpty);
  });

  test('a 401 on a request that carried no token changes nothing', () async {
    tokenService.token = null;
    interceptor.clearToken();
    await fire('/api/v1/subjects');
    await Future<void>.delayed(Duration.zero);
    expect(adapter.seen.single.headers.containsKey('token'), isFalse);
    expect(tokenService.deleteCalls, 0);
    expect(events, isEmpty);
  });

  test('a non-401 error changes nothing', () async {
    adapter = _StatusAdapter(400);
    dio.httpClientAdapter = adapter;
    await fire('/api/v1/subjects');
    await Future<void>.delayed(Duration.zero);
    expect(tokenService.deleteCalls, 0);
    expect(events, isEmpty);
  });

  test('after signing in again the next expiry fires again', () async {
    await fire('/api/v1/subjects');
    await Future<void>.delayed(Duration.zero);
    tokenService.token = 'new-token';
    interceptor.setToken('new-token');
    await fire('/api/v1/exams');
    await Future<void>.delayed(Duration.zero);
    expect(events.length, 2);
  });

  test('the caller still receives the DioException', () async {
    Object? caught;
    try {
      await dio.get<dynamic>('/api/v1/subjects');
    } on DioException catch (e) {
      caught = e;
    }
    expect(caught, isA<DioException>());
    expect((caught! as DioException).response?.statusCode, 401);
  });
}
