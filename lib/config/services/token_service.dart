import 'package:examy_app/config/base_response/base_response.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

@singleton
class TokenService {
  static const _tokenKey = 'auth_token';
  final FlutterSecureStorage _storage;

  TokenService(this._storage);

  String? _sessionToken;

  Future<BaseResponse<bool>> saveToken(
    String token, {
    bool remember = true,
  }) async {
    _sessionToken = token;
    try {
      if (remember) {
        await _storage.write(key: _tokenKey, value: token);
      } else {
        await _storage.delete(key: _tokenKey);
      }
      return SuccessBaseResponse<bool>(data: true);
    } catch (e) {
      return ErrorBaseResponse<bool>(errorObj: e);
    }
  }

  Future<String?> getToken() async =>
      _sessionToken ?? await _storage.read(key: _tokenKey);

  Future<void> deleteToken() {
    _sessionToken = null;
    return _storage.delete(key: _tokenKey);
  }
}
