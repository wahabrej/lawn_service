import 'package:shared_preferences/shared_preferences.dart';

class StripeAccountIdStorage {
  static const _key = "stripeAccountId";

  Future<void> saveStripeAccountId(String stripeAccountId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, stripeAccountId);
  }

  // Retrieve the Stripe Account ID
  Future<String?> getStripeAccountId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_key);
  }

  // Clear the Stripe Account ID
  Future<void> clearStripeAccountId() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
