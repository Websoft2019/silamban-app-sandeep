import 'package:dio/dio.dart';

abstract class AuthRemoteDataSource {
  Future<Response<dynamic>> login({
    required String email,
    required String password,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio _dio;
  AuthRemoteDataSourceImpl(this._dio);

  @override
  Future<Response<dynamic>> login({
    required String email,
    required String password,
  }) {
    return _dio.post(
      '/login',
      data: {
        'email': email,
        'password': password,
      },
    );
  }
}
