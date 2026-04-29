import 'package:get/get.dart';
import 'package:kid_bank_app/modules/junior_banking/junior_banking_controller.dart';

class JuniorBankingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JuniorBankingController>(() => JuniorBankingController());
  }
}
