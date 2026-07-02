import 'package:dio/dio.dart';
import 'package:lesson1_5/data/model/auth_model.dart';

abstract class AuthRemoteDatasource {
  Future<AuthModel> login({required String username, required String password});
}

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  final Dio dio;
  AuthRemoteDatasourceImpl(this.dio);

  @override
  Future<AuthModel> login({
    required String username,
    required String password,
  }) async {
    final responce = await dio.post(
      '/auth/login',
      data: {
        'username': username,
        'password': password,
      }
    );

    return AuthModel.fromJson(responce.data);
  }
}
