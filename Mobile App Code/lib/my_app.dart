import 'package:autilyze/routes/app_routes.dart';
import 'package:autilyze/splash.dart';
import 'package:autilyze/utils/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme : HkAppTheme.lightTheme,
      darkTheme: HkAppTheme.darkTheme,
      getPages: AppRoutes.pages,
      home: const SplashScreen(),
    );
  }
}
