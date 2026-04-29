import 'package:get/get.dart';
import 'package:kid_bank_app/core/constants/app_color.dart';
import 'package:kid_bank_app/core/constants/app_image.dart';
import 'package:kid_bank_app/routes/app_route.dart';

class HomeController extends GetxController {
  bool isBoyMode = true;

  final List<Map<String, dynamic>> gridItem = [
    {
      'title': 'Wallet',
      'icon': AppImage().wallet,
      'route': AppRoute.wallet,
    },
    {
      'title': 'Scan',
      'icon': AppImage().scan,
      'route': AppRoute.scan,
    },
    {
      'title': 'Request',
      'icon': AppImage().req,
      'route': AppRoute.request,
    },
    {
      'title': 'Goal',
      'icon': AppImage().goal,
      'route': AppRoute.goal,
    },
    {
      'title': 'Transfer',
      'icon': AppImage().transfer,
      'route': AppRoute.transfer,
    },
    {
      'title': 'Saving',
      'icon': AppImage().saving,
      'route': AppRoute.saving,
    },
  ];

  void toggleThemeMode() {
    isBoyMode = !isBoyMode;
    Get.changeTheme(isBoyMode ? AppColor.boyMode : AppColor.girlMode);
    update();
  }
}
