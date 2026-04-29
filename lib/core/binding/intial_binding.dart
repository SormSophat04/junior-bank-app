import 'package:get/get.dart';
import 'package:kid_bank_app/modules/home/home_controller.dart';
import 'package:kid_bank_app/modules/splash/splash_controller.dart';

class IntialBinding extends Bindings {
  @override
  void dependencies() {
      Get.lazyPut<SplashController>(() => SplashController());
      Get.lazyPut<HomeController>(() => HomeController());
  }
}