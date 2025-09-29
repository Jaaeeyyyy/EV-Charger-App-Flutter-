import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../../routes/app_routes.dart';

/// Simple splash screen that decides where to navigate next.
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    // Schedule navigation after the first frame. Avoids leaving timers pending
    // during widget tests and ensures navigation occurs once the build
    // completes.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final authController = Get.find<AuthController>();
      if (authController.userName.isNotEmpty) {
        Get.offAllNamed(AppRoutes.home);
      } else {
        Get.offAllNamed(AppRoutes.login);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}