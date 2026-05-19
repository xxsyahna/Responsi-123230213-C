import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'theme/app_theme.dart';
import 'controllers/auth_controller.dart';
import 'views/login_page.dart';
import 'views/main_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi AuthController di awal aplikasi
  final authC = Get.put(AuthController());
  await authC.checkLoginStatus();

  runApp(MyApp(authC: authC));
}

class MyApp extends StatelessWidget {
  final AuthController authC;
  const MyApp({super.key, required this.authC});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Responsi 123230213',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      // Jika sudah login, langsung ke MainPage (Home & Profile), jika belum ke LoginPage
      home: Obx(() => authC.isLoggedIn.value ? const MainPage() : LoginPage()),
    );
  }
}
