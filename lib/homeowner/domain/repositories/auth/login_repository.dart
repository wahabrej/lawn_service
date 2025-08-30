import '../../../data/model/auth/login/login_response_model.dart';

abstract class LoginRepository {
  Future<LoginResponseModel> login(String email, String password);
}