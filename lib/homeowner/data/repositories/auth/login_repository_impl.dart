import 'package:flutter/widgets.dart';
import 'package:lawn_lemur/cors/services/stripe_account_id_storage.dart';
import 'package:lawn_lemur/cors/services/user_id_storage.dart';
import 'package:lawn_lemur/cors/services/user_type_storage.dart';

import '../../../../cors/services/api_services.dart';
import '../../../../cors/services/token_storage.dart';
import '../../../../cors/services/user_email_storage.dart';
import '../../../domain/repositories/auth/login_repository.dart';
import '../../model/auth/login/login_response_model.dart';

class LoginRepositoryImpl implements LoginRepository {
  final ApiService apiService;
  final TokenStorage tokenStorage;
  final UserIdStorage userIdStorage;
  final UserTypeStorage userTypeStorage;
  final StripeAccountIdStorage stripeAccountIdStorage;

  LoginRepositoryImpl(this.apiService, this.tokenStorage, this.userIdStorage, this.userTypeStorage, this.stripeAccountIdStorage);

  @override
  Future<LoginResponseModel> login(String email, String password) async {
    final response = await apiService.post('/api/users/login', data: {
      'email': email,
      'password': password,
    });

    final loginData = LoginResponseModel.fromJson(response.data);

    if (loginData.token != null) {
      await tokenStorage.saveToken(loginData.token!);
      await userIdStorage.saveUserId(loginData.user!.sId!);
      await userTypeStorage.saveUserType(loginData.user!.role!);
      await UserEmailStorage.saveUserEmail(loginData.user!.email!);
      await stripeAccountIdStorage.saveStripeAccountId(loginData.user!.stripeAccountId!);

      debugPrint("Stripe Id:${stripeAccountIdStorage.getStripeAccountId().toString()}");
    }


    // if (loginData.token != null) {
    //   await tokenStorage.saveToken(loginData.token!);
    //
    //   final userId = loginData.user?.sId;
    //   if (userId != null) {
    //     await userIdStorage.saveUserId(userId);
    //   }
    // }


    return loginData;
  }
}
