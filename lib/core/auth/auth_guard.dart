import '../../core/app_export.dart';
import '../../data/apiClient/api_client.dart';

class AuthGuard {
  static final ApiClient _apiClient = ApiClient();

  /// Check if user is authenticated
  static bool isAuthenticated() {
    final token = _apiClient.getToken();
    return token != null && token.isNotEmpty;
  }

  /// Redirect to login if not authenticated
  static void requireAuth() {
    if (!isAuthenticated()) {
      Get.offAllNamed(AppRoutes.loginScreen);
    }
  }

  /// Check authentication and redirect if needed
  static bool checkAuthAndRedirect() {
    if (!isAuthenticated()) {
      Get.offAllNamed(AppRoutes.loginScreen);
      return false;
    }
    return true;
  }

  /// Logout user and redirect to login
  static void logout() {
    _apiClient.clearToken();
    Get.offAllNamed(AppRoutes.loginScreen);
  }
}