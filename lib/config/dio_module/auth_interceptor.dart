import 'package:dio/dio.dart';
import 'package:examy_app/config/error_handler/error_handler.dart';
import 'package:examy_app/config/services/session_manager.dart';
import 'package:examy_app/config/services/token_service.dart';
import 'package:examy_app/core/constants/app_endpoints.dart';
import 'package:injectable/injectable.dart';

/// Puts the saved token on every outgoing request, and reads the answer the
/// other way round: a 401 on a request that carried the token means the
/// session is dead, so the token is dropped here once and [SessionManager]
/// tells the app to go back to sign in. No feature has to handle an expired
/// token by itself.
@singleton
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._tokenService, this._sessionManager);

  static const String tokenHeader = 'token';

  final TokenService _tokenService;
  final SessionManager _sessionManager;

  String? _accessToken;

  /// Set once a 401 has already been handled, so a burst of parallel requests
  /// failing together ends the session once instead of once per request.
  /// [setToken] opens it again for the next session.
  bool _expiryHandled = false;

  void setToken(String token) {
    _accessToken = token;
    _expiryHandled = false;
  }

  void clearToken() => _accessToken = null;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = _accessToken ?? await _tokenService.getToken();
    if (token != null && token.isNotEmpty) {
      options.headers[tokenHeader] = token;
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (_isExpiredSession(err)) {
      await _endSession();
    }
    // The error still travels to the caller: the screen that made the call
    // keeps its normal error handling, it just is not the place that decides
    // what an expired session means.
    handler.next(err);
  }

  bool _isExpiredSession(DioException err) {
    if (_expiryHandled) return false;
    if (err.response?.statusCode != ResponseCode.unauthorized) return false;
    // A 401 only means "your session died" when this request went out with the
    // token. Without it the server is refusing an anonymous call, and nothing
    // in the session changed.
    if (!err.requestOptions.headers.containsKey(tokenHeader)) return false;
    return !_isCredentialEndpoint(err.requestOptions);
  }

  /// Sign in, sign up, forget password and the two reset steps answer 401 for a
  /// wrong password or an invalid code. Those screens keep their own error
  /// handling and this interceptor never sends them to the sign-in page.
  bool _isCredentialEndpoint(RequestOptions options) {
    final path = _pathOf(options);
    return AppEndpoints.credentialEndpoints.any(
      (endpoint) => path.endsWith(endpoint),
    );
  }

  String _pathOf(RequestOptions options) {
    final path = options.uri.path;
    return path.endsWith('/') ? path.substring(0, path.length - 1) : path;
  }

  Future<void> _endSession() async {
    _expiryHandled = true;
    clearToken();
    try {
      await _tokenService.deleteToken();
    } finally {
      // Even if the storage write fails, the session is over: the token is
      // gone from memory and he must sign in again.
      _sessionManager.notifySessionExpired();
    }
  }
}
