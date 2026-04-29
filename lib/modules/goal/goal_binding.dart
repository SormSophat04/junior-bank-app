import 'package:get/get.dart';
import 'package:kid_bank_app/modules/goal/goal_controller.dart';

class GoalBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GoalController>(() => GoalController());
  }
}
