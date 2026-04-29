import 'package:get/get.dart';
import 'package:kid_bank_app/modules/transfer/transfer_controller.dart';

class TransferBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TransferController>(() => TransferController());
  }
}
