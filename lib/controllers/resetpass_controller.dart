import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class ResetpassController extends GetxController {
  // -------controller----------
  TextEditingController resetPassController = TextEditingController();

  // -----reset password---------
  resetPassword(String email) async {
    if (email.isEmpty) {
      Get.snackbar(
        "Error",
        "Please enter your email address",
        snackPosition: SnackPosition.BOTTOM,
      );
    } else {
      UserCredential? userCredential;
      try {
        await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
        Get.snackbar(
          "Success",
          "Password reset email sent successfully",
          snackPosition: SnackPosition.BOTTOM,
        );
      } catch (e) {
        Get.snackbar(
          "Error",
          e.toString(),
          snackPosition: SnackPosition.BOTTOM,
        );
      }
      try {} on FirebaseAuthException catch (e) {
        Get.snackbar(
          "Error",
          e.message.toString(),
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    }
  }
}
