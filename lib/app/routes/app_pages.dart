import 'package:bmi_calculator2/app/bindings/bmi_binding.dart';
import 'package:bmi_calculator2/app/views/home_view.dart';
import 'package:bmi_calculator2/app/views/result_view.dart';

import 'app_routes.dart';
import 'package:get/get.dart';

class AppPages {
  static final List<GetPage> pages = [
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: BmiBinding(),
    ),
    GetPage(
      name: AppRoutes.result,
      page: () => const ResultView(),
    ),
  ];
}
