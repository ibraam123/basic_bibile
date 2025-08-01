import 'package:basic_bibile/services/api_service.dart';
import 'package:basic_bibile/views/chapter_details_screen.dart';
import 'package:basic_bibile/views/chapters_screen.dart';
import 'package:basic_bibile/views/home_screen.dart';
import 'package:basic_bibile/views/splash_screen.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'binding/bindings.dart';
import 'controllers/bible_controller.dart';

void main() {
  final dio = Dio();
  final bibleApiService = BibleApiService(dio);
  Get.put(BibleController(bibleApiService));

  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      child: GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Basic Bible",
        initialRoute: SplashScreen.routeName,
        initialBinding: Binding(),
        getPages: [
          GetPage(name: SplashScreen.routeName, page: () => const SplashScreen()),
          GetPage(name: HomeScreen.routeName, page: () => const HomeScreen()),
          GetPage(name: ChaptersScreen.routeName, page: () => const ChaptersScreen()),
          GetPage(name: ChapterDetailsScreen.routeName, page: () => const ChapterDetailsScreen()),
        ],
      ),
    );
  }
}

