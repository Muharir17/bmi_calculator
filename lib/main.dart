import 'package:bmi_calculator2/app/routes/app_pages.dart';
import 'package:bmi_calculator2/app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BMI Calculator',
      initialRoute: AppRoutes.home,
      getPages: AppPages.pages,
    );
  }
}
