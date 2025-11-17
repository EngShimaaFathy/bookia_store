

import 'dart:async';

import 'package:bookia_store/core/constant/appImages.dart';
import 'package:bookia_store/core/route/navigation.dart';
import 'package:bookia_store/feature/welcome/homescreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override

  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => WelcomeScreen()));
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(AppImages.logo),
            Gap(10),
            Text('Order Your Book Now !',style: TextStyle(fontSize: 30),)

          ],
        ),
      ),

    );
  }
}
