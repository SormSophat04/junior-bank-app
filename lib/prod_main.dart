import 'package:kid_bank_app/core/config/app_config.dart';
import 'package:kid_bank_app/core/config/flavor.dart';
import 'package:kid_bank_app/main.dart';

void main() {
  AppConfig.init(Flavor.prod);
  mainFlavor();
}
