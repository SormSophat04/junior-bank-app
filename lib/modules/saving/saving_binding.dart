import 'package:get/get.dart';
import 'package:kid_bank_app/modules/saving/saving_controller.dart';

class SavingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SavingController>(() => SavingController());
  }
}
