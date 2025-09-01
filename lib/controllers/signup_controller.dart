import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:wedding_app/views/bottomnavbar_screen.dart';

class SignupController extends GetxController {
  // ------controllers-----------
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();

  // -------sign up with email---------
  signupWithEmail(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      Get.snackbar('Error', 'Enter required fields');
      return;
    }
    UserCredential? userCredential;
    try {
      userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password)
          .then((v) => Get.offAll(() => NavigationBarScreen()));
    } on FirebaseAuthException catch (e) {
      Get.snackbar('error', e.code.toString());
    }
  }
}
