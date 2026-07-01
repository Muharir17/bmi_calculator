
import 'package:bmi_calculator2/app/controllers/bmi_controller.dart';
import 'package:get/get.dart';

class BmiBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BmiController>(() => BmiController());
  }
}