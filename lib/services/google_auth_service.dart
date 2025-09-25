import 'package:google_sign_in/google_sign_in.dart';
import 'package:get/get.dart';
import '../data/apiClient/api_client.dart';
import 'package:get_storage/get_storage.dart';

class GoogleAuthService extends GetxService {
  static GoogleAuthService get to => Get.find();
  
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    serverClientId: '908177884186-5ah777omjr219n9svjqhtfbus69rm1ml.apps.googleusercontent.com',
  );
  
  final storage = GetStorage();
  final ApiClient apiClient = ApiClient();
  
  Future<bool> signInWithGoogle() async {
    try {
      // Sign out first to ensure account selection
      await _googleSignIn.signOut();
      
      // Sign in with Google
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      
      if (googleUser == null) {
        // User cancelled the sign-in
        return false;
      }
      
      // Get auth details
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      
      // Send token to backend
      final response = await apiClient.attachGoogle(
        googleToken: googleAuth.idToken ?? '',
      );
      
      if (response != null) {
        // Save user data if needed
        if (response['token'] != null) {
          await storage.write('token', response['token']);
        }
        if (response['user'] != null) {
          await storage.write('user', response['user']);
        }
        return true;
      }
      
      return false;
    } catch (e) {
      print('Error during Google sign-in: $e');
      return false;
    }
  }
  
  Future<void> signOut() async {
    await _googleSignIn.signOut();
  }
  
  Future<bool> isSignedIn() async {
    return await _googleSignIn.isSignedIn();
  }
}