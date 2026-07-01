import 'package:bmi_calculator2/app/models/bmi_models.dart';
import 'package:bmi_calculator2/app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class BmiController extends GetxController {
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();

  final RxDouble bmiResult = 0.0.obs;
  final RxString bmiCategory = ''.obs;
  final RxString bmiDescription = ''.obs;

  BmiModel? lastResult;

    void calculateBmi() {
    final double? height = double.tryParse(heightController.text);
    final double? weight = double.tryParse(weightController.text);

    if (height == null || weight == null || height <= 0 || weight <= 0) {
      Get.snackbar(
        'Input Tidak Valid',
        'Masukkan tinggi badan dan berat badan yang valid.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade400,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

    final double heightInMeter = height / 100;
    final double bmi = weight / (heightInMeter * heightInMeter);

    String category;
    String description;

    if (bmi < 18.5) {
      category = 'Kurus (Underweight)';
      description =
          'BMI kamu di bawah normal. Disarankan untuk meningkatkan asupan nutrisi dan konsultasi dengan ahli gizi.';
    } else if (bmi < 25.0) {
      category = 'Normal';
      description =
          'Selamat! BMI kamu berada dalam rentang ideal. Pertahankan pola makan sehat dan olahraga rutin.';
    } else if (bmi < 30.0) {
      category = 'Gemuk (Overweight)';
      description =
          'BMI kamu sedikit di atas normal. Pertimbangkan untuk menjaga pola makan dan meningkatkan aktivitas fisik.';
    } else {
      category = 'Obesitas';
      description =
          'BMI kamu termasuk kategori obesitas. Sangat disarankan untuk berkonsultasi dengan dokter atau ahli gizi.';
    }

    bmiResult.value = double.parse(bmi.toStringAsFixed(1));
    bmiCategory.value = category;
    bmiDescription.value = description;

    lastResult = BmiModel(
      height: height,
      weight: weight,
      bmi: bmiResult.value,
      category: category,
      description: description,
    );

    Get.toNamed(AppRoutes.result);
}

    void reset() {
      heightController.clear();
      weightController.clear();
      bmiResult.value = 0.0;
      bmiCategory.value = '';
      bmiDescription.value = '';
      lastResult = null;
      Get.back();
  }

  @override
  void onClose() {
    heightController.dispose();
    weightController.dispose();
    super.onClose();
  }

}