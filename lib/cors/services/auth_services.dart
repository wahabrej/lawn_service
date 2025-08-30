import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthServices {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  // Login with Google
  Future<UserCredential?> loginWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null; // cancelled

      final GoogleSignInAuthentication googleAuth =
      await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Get user details after login
      UserCredential userCredential = await _auth.signInWithCredential(credential);

      // Print user details (email, display name, role)
      print('User Email: ${userCredential.user?.email}');
      print('User Name: ${userCredential.user?.displayName}');
      print('User Role: ${userCredential.user?.uid}'); // Or fetch role from Firestore if stored separately

      return userCredential;
    } catch (e) {
      print('Google login error: $e');
      return null;
    }
  }

  // Logout method
  Future<void> logout() async {
    try {
      await _googleSignIn.signOut(); // Sign out from Google
      await _auth.signOut(); // Sign out from Firebase
    } catch (e) {
      print("Logout error: $e");
    }
  }
}
