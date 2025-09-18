import 'package:get/get.dart';
import 'package:unihox/chat/chat_screen.dart';
import 'package:unihox/chat/spalsh_screem.dart';
import '../views/auth/login_screen.dart';
import '../views/auth/signup_screen.dart';

import '../bindings/auth_binding.dart';
import '../bindings/chat_binding.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.splash, page: () => SplashScreen(), binding: AuthBinding()),
    GetPage(name: AppRoutes.login, page: () => LoginScreen(), binding: AuthBinding()),
    GetPage(name: AppRoutes.signup, page: () => SignupScreen(), binding: AuthBinding()),
    GetPage(name: AppRoutes.chat, page: () => ChatScreen(), binding: ChatBinding()),
  ];
}
