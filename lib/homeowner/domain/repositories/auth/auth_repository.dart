import '../../entities/user/user.dart';

abstract class AuthRepository {
  Future<(User user, String token)> verifyEmailOtp(String otp);
}
