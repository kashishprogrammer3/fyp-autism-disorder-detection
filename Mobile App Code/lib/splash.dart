import 'dart:async';
import 'package:autilyze/utils/constants/colors.dart';
import 'package:autilyze/utils/constants/images_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'features/app/screens/home.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _visible = true;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startBlinking();
    _navigateToNextScreen();
  }

  void _startBlinking() {
    _timer = Timer.periodic(const Duration(milliseconds: 300), (timer) {
      if (timer.tick <= 10) { // ~3 seconds
        setState(() => _visible = !_visible);
      } else {
        timer.cancel();
        setState(() => _visible = true); // Ensure visible at end
      }
    });
  }

  void _navigateToNextScreen() {
    Future.delayed(const Duration(seconds: 5), () {
      // Replace with your actual screen (e.g. HomeScreen, LoginScreen etc.)
      Get.offAll(() => const HomeScreen());
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HkColors.black,
      body: Center(
        child: AnimatedOpacity(
          opacity: _visible ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 300),
          child: Image.asset(
            HkImages.lightAppLogo,
            height: 256,
            width: 256,
          ),
        ),
      ),
    );
  }
}
