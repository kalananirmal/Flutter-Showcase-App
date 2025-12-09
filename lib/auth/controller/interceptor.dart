// ignore_for_file: lines_longer_than_80_chars

import 'dart:convert';

import 'package:flutter_showcase/auth/auth.dart';
import 'package:flutter_showcase/utils/utils.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor({this.rejectIfNoSession = false});
  final bool rejectIfNoSession;
  final Box<String> _storage =
      Hive.box<String>(GetIt.instance<AppSettings>().sessionSecretKey);

  Future<Session?> getCurrentSession() async {
    final session = _storage.get('session');
    if (session == null) {
      return null;
    }
    return Session.fromJson(jsonDecode(session) as Map<String, dynamic>);
  }

  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final session = await getCurrentSession();
    if (session == null && rejectIfNoSession) {
      handler.reject(DioException(
          requestOptions: options, error: 'No session found, please login.'));
    } else if (session != null) {
      options.headers['x-access-token'] = session.accessToken;
    }
    super.onRequest(options, handler);
  }
}
