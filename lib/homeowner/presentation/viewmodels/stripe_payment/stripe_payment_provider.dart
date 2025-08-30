import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import '../../../../cors/services/token_storage.dart';

class StripePaymentProvider extends ChangeNotifier {
  bool _isPaymentLoading = false;
  bool get isPaymentLoading => _isPaymentLoading;
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  setLoading(bool value) {
    _isLoading=value;
    notifyListeners();
  }

  Future<void> stripePayment(
    String email,
    String paymentMethodId,
    String jobId,
    double jobPrice,
    String currency,
    String customerId,
  ) async {
    setLoading(true);
    _isPaymentLoading = true;
    notifyListeners();
    final url = Uri.parse(ApiEndpoints.stripe_payment);
    final TokenStorage _tokenStorage = TokenStorage();
    final String? accessToken = await _tokenStorage.getToken();
    print('Access Token: $accessToken');
    if (accessToken == null || accessToken.isEmpty) {
      throw Exception('No authentication token found. Please log in.');
    }
    try {
      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
        body: json.encode({'email': email, 'paymentMethodId': paymentMethodId}),
      );
      if (response.statusCode == 200) {
        print("Payment successful: ${response.body}");

        final responseBody = json.decode(response.body);
        final customerIdFromResponse = responseBody['customerId'];
        print("Customer ID from response: $customerIdFromResponse");

        await _confirmAppointment(
          jobId,
          accessToken,
          jobPrice,
          currency,
          customerIdFromResponse,
          email,
        );
      } else {
        print("Payment failed: ${response.body}");
        throw Exception('Payment failed. Please try again later.');
      }
    } catch (e) {
      print("Error during payment: $e");
      throw Exception('Error during payment processing. Please try again.');
    } finally {
      _isPaymentLoading = false;
      setLoading(false);

      notifyListeners();
    }
  }

  Future<void> _confirmAppointment(
    String jobId,
    String accessToken,
    double jobPrice,
    String currency,
    String customerId,
    String email,
  ) async {
    final url = Uri.parse(ApiEndpoints.appointment_confirm_with_pay(jobId));

    try {
      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'amount': jobPrice,
          'currency': currency,
          "customerId": customerId,
        }),
      );

      if (response.statusCode == 200) {
        final responseBody = json.decode(response.body);
        final String clientSecret = responseBody['clientSecret'];

        await Stripe.instance.confirmPayment(
          paymentIntentClientSecret: clientSecret,
          data: PaymentMethodParams.card(
            paymentMethodData: PaymentMethodData(
              billingDetails: BillingDetails(email: email),
            ),
          ),
        );
        print("Appointment confirmed: ${response.body}");
      } else {
        print("Appointment confirmation failed: ${response.body}");
        throw Exception('Appointment confirmation failed.');
      }
    } catch (e) {
      print("Error during appointment confirmation: $e");
      throw Exception('Error confirming appointment.');
    }
  }
}
