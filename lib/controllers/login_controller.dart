import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wedding_app/views/bottomnavbar_screen.dart';
import 'package:wedding_app/views/login_screen.dart';

class LoginController extends GetxController {
  //-------controllers----------
  TextEditingController loginemailController = TextEditingController();
  TextEditingController loginpassController = TextEditingController();

  // ---------login with email------------

  loginWithEmail(String emaill, String passwordd) async {
    if (emaill.isEmpty || passwordd.isEmpty) {
      Get.snackbar('Error', 'Enter Required fields');
      return;
    }
    try {
      await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: emaill, password: passwordd)
          .then((v) => Get.offAll(() => NavigationBarScreen()));
    } on FirebaseAuthException catch (e) {
      Get.snackbar('error', e.code.toString());
    }
  }

  // ---------logout--------
  logout() async {
    try {
      await FirebaseAuth.instance.signOut();

      Get.offAll(() => const LoginScreen());
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to logout: $e",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}
