import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:kid_bank_app/modules/goal/goal_binding.dart';
import 'package:kid_bank_app/modules/goal/goal_view.dart';
import 'package:kid_bank_app/modules/home/home_binding.dart';
import 'package:kid_bank_app/modules/home/home_view.dart';
import 'package:kid_bank_app/modules/junior_banking/junior_banking_binding.dart';
import 'package:kid_bank_app/modules/junior_banking/junior_banking_view.dart';
import 'package:kid_bank_app/modules/request/request_binding.dart';
import 'package:kid_bank_app/modules/request/request_view.dart';
import 'package:kid_bank_app/modules/saving/saving_binding.dart';
import 'package:kid_bank_app/modules/saving/saving_view.dart';
import 'package:kid_bank_app/modules/scan/scan_binding.dart';
import 'package:kid_bank_app/modules/scan/scan_view.dart';
import 'package:kid_bank_app/modules/splash/splash_binding.dart';
import 'package:kid_bank_app/modules/splash/splash_view.dart';
import 'package:kid_bank_app/modules/transfer/transfer_binding.dart';
import 'package:kid_bank_app/modules/transfer/transfer_view.dart';
import 'package:kid_bank_app/modules/wallet/wallet_binding.dart';
import 'package:kid_bank_app/modules/wallet/wallet_view.dart';
import 'package:kid_bank_app/routes/app_route.dart';

class AppScreen {
  static final List<GetPage<dynamic>> pages = <GetPage<dynamic>>[
    GetPage<dynamic>(
      name: AppRoute.initial,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoute.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoute.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoute.juniorBanking,
      page: () => const JuniorBankingView(),
      binding: JuniorBankingBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoute.wallet,
      page: () => const WalletView(),
      binding: WalletBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoute.goal,
      page: () => const GoalView(),
      binding: GoalBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoute.transfer,
      page: () => const TransferView(),
      binding: TransferBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoute.saving,
      page: () => const SavingView(),
      binding: SavingBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoute.scan,
      page: () => const ScanView(),
      binding: ScanBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoute.request,
      page: () => const RequestView(),
      binding: RequestBinding(),
    ),
  ];
}
