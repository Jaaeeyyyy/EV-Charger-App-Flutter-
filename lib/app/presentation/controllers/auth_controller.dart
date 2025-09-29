import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../routes/app_routes.dart';

/// Controller responsible for handling user authentication.
class AuthController extends GetxController {
  /// Reactive loading indicator for async operations.
  final loading = false.obs;

  /// Holds the currently authenticated user's name. Empty if not logged in.
  final userName = ''.obs;

  /// Holds an error message to display on auth pages.
  final RxString errorMessage = ''.obs;

  /// In-memory user database stored as a list of maps.
  final RxList<Map<String, String>> _users = <Map<String, String>>[].obs;

  /// Registers a new user. Validates basic fields and checks for duplicate emails.
  void signUp(String name, String email, String password) async {
    loading.value = true;
    errorMessage.value = '';
    await Future.delayed(const Duration(milliseconds: 500));
    final exists = _users.any((u) => u['email'] == email);
    if (exists) {
      errorMessage.value = 'Email already in use.';
      loading.value = false;
      return;
    }
    _users.add({'name': name, 'email': email, 'password': password});
    loading.value = false;
    // Automatically log in after sign up
    login(email, password);
  }

  /// Attempts to log the user in with the provided credentials.
  void login(String email, String password) async {
    loading.value = true;
    errorMessage.value = '';
    await Future.delayed(const Duration(milliseconds: 500));
    final user = _users.firstWhereOrNull(
      (u) => u['email'] == email && u['password'] == password,
    );
    if (user == null) {
      errorMessage.value = 'Invalid email or password.';
      loading.value = false;
      return;
    }
    userName.value = user['name'] ?? '';
    loading.value = false;
    Get.offAllNamed(AppRoutes.home);
  }

  /// Logs the user out by clearing state and returning to login page.
  void logout() {
    userName.value = '';
    Get.offAllNamed(AppRoutes.login);
  }
}