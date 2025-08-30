import 'package:flutter/cupertino.dart';

import '../../../domain/entities/user/user.dart';
import '../../../domain/repositories/auth/auth_repository.dart';
import '../../datasources/remote/auth/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<(User user, String token)> verifyEmailOtp(String otp) async {
    final response = await remoteDataSource.verifyEmailOtp(otp);

    debugPrint('OTP verification response: $response');
    return (response.user, response.token);
  }
}
