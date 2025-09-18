import 'package:get/get.dart';
import '../models/user.dart';
import '../services/storage_service.dart';
import '../routes/app_routes.dart';

class AuthController extends GetxController {
  var isLoggedIn = false.obs;
  var currentUser = Rxn<UserModel>();

  Future<void> login(String email, String password) async {
    final storedUser = await StorageService.getUser();
    final AuthController authController = Get.find<AuthController>();


    if (storedUser.isNotEmpty &&
        storedUser["email"] == email &&
        storedUser["password"] == password) {
      currentUser.value = UserModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: storedUser["name"] ?? "",
        email: email,
      );
      isLoggedIn.value = true;
      Get.snackbar("Login Successful", "Welcome ${storedUser["name"]}!");
      Get.offAllNamed(AppRoutes.chat);
    } else {
      Get.snackbar("Error", "Invalid email or password");
    }
  }

  Future<void> signup(String name, String email, String password) async {
    await StorageService.saveUser(name: name, email: email, password: password);
    currentUser.value = UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      email: email,
    );
    isLoggedIn.value = true;
    Get.snackbar("Signup Successful", "Welcome $name!");
    Get.offAllNamed(AppRoutes.chat);
  }

  Future<void> logout() async {
    await StorageService.clearUser();
    currentUser.value = null;
    isLoggedIn.value = false;
    Get.snackbar("Logout", "You have been logged out");
    Get.offAllNamed(AppRoutes.login);
  }
}
