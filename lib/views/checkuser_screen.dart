import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:wedding_app/views/bottomnavbar_screen.dart';
import 'package:wedding_app/views/login_screen.dart';

class CheckUser extends StatefulWidget {
  const CheckUser({super.key});

  @override
  State<CheckUser> createState() => _CheckUserState();
}

class _CheckUserState extends State<CheckUser> {
  Widget checkUserr() {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      return const NavigationBarScreen();
    } else {
      return const LoginScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return checkUserr();
  }
}
