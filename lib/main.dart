import 'package:bookia_store/feature/main/mainAppScreen.dart';
import 'package:bookia_store/screens/create%20new%20password.dart';
import 'package:bookia_store/screens/forgetPassword.dart';
import 'package:bookia_store/feature/welcome/homescreen.dart';
import 'package:bookia_store/feature/auth/presentation/page/login.dart';
import 'package:bookia_store/screens/otpVerfication.dart';
import 'package:bookia_store/screens/registerScreen.dart';
import 'package:bookia_store/feature/splash/splashScreen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:MainAppScreen(),
    );
  }
}

