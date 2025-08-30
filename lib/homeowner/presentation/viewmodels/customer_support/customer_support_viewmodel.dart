import 'package:flutter/cupertino.dart';

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import 'package:lawn_lemur/cors/routes/route_names.dart';
import 'package:lawn_lemur/cors/services/user_type_storage.dart';

import '../../../../cors/services/token_storage.dart';
import '../../../data/model/customer_support/customer_support_response_model.dart';

class CustomerSupportViewModel with ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;

  Future<void> submitSupportRequest({
    required String name,
    required String email,
    required String issue,
    required BuildContext context,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final token = await TokenStorage().getToken();
      if (token == null) {
        throw Exception("User not authenticated.");
      }

      final response = await http.post(
        Uri.parse("${ApiEndpoints.baseUrl}/api/support/create"),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'name': name,
          'email': email,
          'issue': issue,
        }),
      );

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        final customerSupportResponse = CustomerSupportResponseModel.fromJson(responseData);
        // Handle the success response (e.g., show a success message)
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(customerSupportResponse.message ?? 'Support request submitted successfully')),
        );
        if(UserTypeStorage().getUserType()=="user")
          {
            Navigator.pushNamed(context, RouteNames.parentScreens);
          }
        else
          {
            Navigator.pushNamed(context, RouteNames.lemur_parentScreens);
          }
      } else {
        throw Exception('Failed to submit request.');
      }
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
