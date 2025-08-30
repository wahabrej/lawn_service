import '../../entities/user/user.dart';
import '../../repositories/auth/auth_repository.dart';

class VerifyEmailOtpUseCase {
  final AuthRepository repository;

  VerifyEmailOtpUseCase(this.repository);

  Future<(User user, String token)> call(String otp) {
    return repository.verifyEmailOtp(otp);
  }
}
