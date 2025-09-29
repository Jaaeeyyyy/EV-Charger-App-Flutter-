import 'package:get/get.dart';
import '../presentation/controllers/auth_controller.dart';

/// Binding that injects the AuthController when needed.
class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(() => AuthController());
  }
}