import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';
import 'dart:convert';
import 'package:get/get.dart';
import '../routes/app_routes.dart';
import '../data/apiClient/api_client.dart';

class GoogleSignInService {
  static final GoogleSignIn _googleSignIn = GoogleSignIn();
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final storage = GetStorage();
  static final ApiClient _apiClient = ApiClient();

  static Future<void> signInWithGoogle(BuildContext context, {bool isSignUp = false}) async {
    try {
      // Check if Firebase is initialized
      try {
        Firebase.app();
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Firebase not configured. Please add google-services.json'),
            backgroundColor: Colors.orange,
          ),
        );
        print('❌ Firebase is not initialized. Please add google-services.json to android/app/');
        return;
      }

      // Sign out first to force account selection
      await _googleSignIn.signOut();

      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        return;
      }

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      String? idToken;

      try {
        final credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );

        final UserCredential userCredential = await _auth.signInWithCredential(credential);
        print('🔍 [GOOGLE_AUTH] Firebase user authenticated: ${userCredential.user?.uid}');
        idToken = await userCredential.user?.getIdToken();
      } catch (e) {
        // If there's a type casting error, try to get the token directly from current user
        print('⚠️ [GOOGLE_AUTH] Type casting error: $e');
        print('⚠️ [GOOGLE_AUTH] Trying alternative method...');

        // Wait longer for Firebase auth state to update
        await Future.delayed(Duration(milliseconds: 1000));

        final currentUser = _auth.currentUser;
        if (currentUser != null) {
          print('🔍 [GOOGLE_AUTH] Found current user: ${currentUser.uid}');
          idToken = await currentUser.getIdToken();
        } else {
          // Try to sign in silently to refresh the auth state
          print('⚠️ [GOOGLE_AUTH] No current user, trying silent sign-in...');
          final GoogleSignInAccount? silentUser = await _googleSignIn.signInSilently();
          if (silentUser != null) {
            final GoogleSignInAuthentication silentAuth = await silentUser.authentication;
            final silentCredential = GoogleAuthProvider.credential(
              accessToken: silentAuth.accessToken,
              idToken: silentAuth.idToken,
            );

            // Try without catching the error this time
            try {
              final silentUserCredential = await _auth.signInWithCredential(silentCredential);
              idToken = await silentUserCredential.user?.getIdToken();
              print('🔍 [GOOGLE_AUTH] Silent sign-in successful');
            } catch (silentError) {
              print('⚠️ [GOOGLE_AUTH] Silent sign-in also failed, but checking current user again...');
              final finalUser = _auth.currentUser;
              if (finalUser != null) {
                idToken = await finalUser.getIdToken();
                print('🔍 [GOOGLE_AUTH] Got token from final user check');
              }
            }
          }
        }
      }

      if (idToken != null) {
        // Debug logging
        print('🔍 [GOOGLE_AUTH] Firebase ID Token length: ${idToken.length}');
        print('🔍 [GOOGLE_AUTH] Firebase ID Token (first 50 chars): ${idToken.substring(0, 50)}...');
        print('🔍 [GOOGLE_AUTH] User email: ${googleUser.email}');

        // Backend handles both login and registration automatically
        // If user exists → logs them in
        // If user doesn't exist → creates account and logs them in
        final requestBody = {
          'idToken': idToken,
          'email': googleUser.email,
          'displayName': googleUser.displayName,
          'photoUrl': googleUser.photoUrl,
        };

        print('📤 [GOOGLE_AUTH] Sending request to backend...');
        print('📤 [GOOGLE_AUTH] Request body keys: ${requestBody.keys.toList()}');

        final response = await http.post(
          Uri.parse('http://94.131.82.54:15030/api/auth/google-signin'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(requestBody),
        );

        print('📥 [GOOGLE_AUTH] Response status: ${response.statusCode}');
        print('📥 [GOOGLE_AUTH] Response body: ${response.body}');

        if (response.statusCode == 200 || response.statusCode == 201) {
          final data = jsonDecode(response.body);

          // Use ApiClient to save token properly - this is what AuthGuard checks
          await _apiClient.saveToken(data['token']);
          await _apiClient.saveUserId(data['userId'].toString());

          // Save additional user info
          await storage.write('email', googleUser.email);
          await storage.write('userName', googleUser.displayName ?? '');
          await storage.write('isLoggedIn', true);

          // Verify token was saved
          final savedToken = _apiClient.getToken();
          print('✅ [GOOGLE_AUTH] Token saved: ${savedToken != null ? 'YES' : 'NO'}');
          print('✅ [GOOGLE_AUTH] Successfully authenticated!');
          print('🔍 [GOOGLE_AUTH] Current route: ${Get.currentRoute}');
          print('🔍 [GOOGLE_AUTH] Attempting navigation to home screen...');

          // Small delay to prevent navigation conflict
          await Future.delayed(Duration(milliseconds: 500));

          // Force navigation to home screen
          try {
            print('🚀 [GOOGLE_AUTH] Navigating to ${AppRoutes.homeScreen}...');
            await Get.offAllNamed(AppRoutes.homeScreen);
            print('✅ [GOOGLE_AUTH] Navigation completed!');
          } catch (navError) {
            print('❌ [GOOGLE_AUTH] Navigation error: $navError');
            // Try alternative navigation method
            Get.toNamed(AppRoutes.homeScreen);
          }
        } else {
          print('❌ [GOOGLE_AUTH] Backend error: ${response.body}');
          throw Exception('Backend authentication failed: ${response.body}');
        }
      } else {
        print('❌ [GOOGLE_AUTH] Failed to get ID token');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to authenticate with Google'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (error) {
      print('❌ [GOOGLE_AUTH] Unexpected error: $error');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('An error occurred during sign in'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  static Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      await _auth.signOut();
      await storage.erase();
    } catch (error) {
      print('Google Sign-Out Error: $error');
    }
  }
}