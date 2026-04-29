import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:kid_bank_app/core/constants/app_color.dart';
import 'package:kid_bank_app/routes/app_route.dart';
import 'package:kid_bank_app/routes/app_screen.dart';

Future<void> mainFlavor() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: ScreenUtil.defaultSize,
      child: GetMaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppColor.boyMode,
        initialRoute: AppRoute.initial,
        getPages: AppScreen.pages,
      ),
    );
  }
}
