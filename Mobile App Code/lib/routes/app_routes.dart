import 'package:autilyze/features/app/screens/live/live_screen.dart';
import 'package:autilyze/routes/routes.dart';
import 'package:get/get.dart';

import '../features/app/screens/help/help_screen.dart';
import '../features/app/screens/home.dart';
import '../features/app/screens/image_upload/image_upload_screen.dart';
import '../features/app/screens/result/result_screen.dart';

class AppRoutes {
  static final pages = [
    GetPage(name: HkRoutes.home, page: () => const HomeScreen()),
    GetPage(name: HkRoutes.live, page: () => LiveScreen()),
    GetPage(name: HkRoutes.upload, page: () => UploadScreen()),
    GetPage(name: HkRoutes.result, page: () => ResultScreen()),
    GetPage(name: HkRoutes.help, page: () => HelpScreen()),
  ];
}
