import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  var isLoggedIn = false.obs;
  var currentUsername = "".obs;
  var isPasswordVisible = false.obs;

  // Ganti dengan 3 digit terakhir NIM kamu
  final String validNimPostfix = "123";

  Future<void> checkLoginStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    isLoggedIn.value = prefs.getBool('isLoggedIn') ?? false;
    currentUsername.value = prefs.getString('username') ?? "";
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  Future<void> login(String username, String password) async {
    // Validasi tambahan di Controller
    if (username.isEmpty || password.isEmpty) {
      Get.snackbar(
        'Error',
        'Username dan Password tidak boleh kosong',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }
    if (username.length < 5) {
      Get.snackbar(
        'Error',
        'Username minimal 5 karakter',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }
    if (password != validNimPostfix) {
      Get.snackbar(
        'Error',
        'Password harus 3 digit terakhir NIM ($validNimPostfix)',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    // Jika sukses
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);
    await prefs.setString('username', username);

    isLoggedIn.value = true;
    currentUsername.value = username;

    Get.snackbar(
      'Sukses',
      'Berhasil Login',
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }

  Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('isLoggedIn');
    await prefs.remove('username');

    isLoggedIn.value = false;
    currentUsername.value = "";
  }
}
