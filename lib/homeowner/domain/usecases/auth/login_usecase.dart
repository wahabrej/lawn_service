import '../../../data/model/auth/login/login_response_model.dart';
import '../../repositories/auth/login_repository.dart';

class LoginUseCase {
  final LoginRepository repository;

  LoginUseCase(this.repository);

  Future<LoginResponseModel> execute(String email, String password) async {
    return await repository.login(email, password);
  }
}
