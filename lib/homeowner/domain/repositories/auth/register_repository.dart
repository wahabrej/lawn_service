import '../../entities/auth/register/register_response.dart';

abstract class RegisterRepository {
  Future<RegisterResponse> register({
    required String name,
    required String email,
    required String password,
    required String role,
  });
}
