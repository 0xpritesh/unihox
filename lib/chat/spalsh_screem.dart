import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../services/storage_service.dart';
import '../../models/user.dart';
import '../../routes/app_routes.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});
  final AuthController authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    _navigate();
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0F2027),
              Color(0xFF203A43),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: const Center(
          child: Text(
            "Chatbot App",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _navigate() async {
    await Future.delayed(const Duration(seconds: 2));
    final storedUser = await StorageService.getUser();

    if (storedUser.isNotEmpty) {
      authController.currentUser.value = UserModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: storedUser["name"] ?? "",
        email: storedUser["email"] ?? "",
      );
      authController.isLoggedIn.value = true;
      Get.offAllNamed(AppRoutes.chat);
    } else {
      Get.offAllNamed(AppRoutes.login);
    }
  }
}
