import 'package:flutter/cupertino.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:lawn_lemur/cors/services/token_storage.dart';
import 'package:lawn_lemur/cors/services/user_id_storage.dart';
import 'package:lawn_lemur/cors/services/user_type_storage.dart';
import 'package:lawn_lemur/cors/services/stripe_account_id_storage.dart';
import 'package:lawn_lemur/cors/services/user_email_storage.dart';
import '../../../../lemur/presentation/model/lemur_auth_model.dart';

class GoogleSignInProvider extends ChangeNotifier {
  String? name;
  String? email;
  String? role;

  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final TokenStorage _tokenStorage = TokenStorage();
  final UserIdStorage _userIdStorage = UserIdStorage();
  final UserTypeStorage _userTypeStorage = UserTypeStorage();
  final StripeAccountIdStorage _stripeAccountIdStorage =
      StripeAccountIdStorage();

  Future<void> signInWithGoogle(String? role) async {
    debugPrint("The user role is $role");

    try {
      GoogleSignInAccount? googleUser = await _googleSignIn.signInSilently();
      if (googleUser == null) {
        googleUser = await _googleSignIn.signIn();
      }
      if (googleUser != null) {
        final googleAuth = await googleUser.authentication;
        final credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );
        UserCredential userCredential = await FirebaseAuth.instance
            .signInWithCredential(credential);
        name = userCredential.user?.displayName;
        email = userCredential.user?.email;
        final url = Uri.parse(ApiEndpoints.google_auth);
        final response = await http.post(
          url,
          body: json.encode({'name': name, 'email': email, 'role': role}),
          headers: {'Content-Type': 'application/json'},
        );
        print("Backend Response: ${response.body}");
        if (response.statusCode == 200) {
          final jsonData = jsonDecode(response.body);
          final loginData = LemurAuthModel.fromJson(jsonData);

          if (loginData.token != null && loginData.user != null) {
            await _tokenStorage.saveToken(loginData.token!);
            await _userIdStorage.saveUserId(loginData.user!.sId!);
            await _userTypeStorage.saveUserType(
              loginData.user!.role ?? 'unknown',
            );
            await UserEmailStorage.saveUserEmail(loginData.user!.email!);
            await _stripeAccountIdStorage.saveStripeAccountId(
              loginData.user!.stripeAccountId ?? '',
            );
            print("User authenticated and data saved successfully");
          } else {
            throw Exception("Invalid response: Missing token or user data");
          }
        } else {
          throw Exception("Failed to authenticate user with the backend");
        }

        // Notify listeners after successful login and data storage
        notifyListeners();
      } else {
        print("Google sign-in failed.");
      }
    } catch (e) {
      print("Error during Google sign-in: $e");
    }
  }
}
