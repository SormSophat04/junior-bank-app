import 'package:get/get.dart';
import 'package:kid_bank_app/modules/request/request_controller.dart';

class RequestBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RequestController>(() => RequestController());
  }
}
