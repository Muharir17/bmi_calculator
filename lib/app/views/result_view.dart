import 'package:bmi_calculator2/app/controllers/bmi_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResultView extends GetView<BmiController> {
  const ResultView({super.key});

  Color _getCategoryColor(String category) {
    if (category.contains('Kurus')) return const Color(0xFF3B82F6);
    if (category.contains('Normal')) return const Color(0xFF22C55E);
    if (category.contains('Gemuk')) return const Color(0xFFF59E0B);

    return const Color(0xFFEF4444);
  }

  IconData _getCategoryIcon(String category) {
    if (category.contains('Kurus')) return Icons.trending_down_rounded;
    if (category.contains('Normal')) return Icons.check_circle_rounded;
    if (category.contains('Gemuk')) return Icons.trending_up_rounded;

    return Icons.warning_rounded;
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Obx(() {
      final bmi = controller.bmiResult.value;
      final category = controller.bmiCategory.value;
      final description = controller.bmiDescription.value;
      final color = _getCategoryColor(category);
      final icon = _getCategoryIcon(category);

      return Scaffold(
        backgroundColor: Color(0xFFF5F6FA),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildTopBar(),
                SizedBox(height: 32),
                _buildResultCard(bmi, category, description, color, icon),
                SizedBox(height: 24),
                _buildDetailCard(color),
                SizedBox(height: 24),
                _buildBackButton(),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _buildTopBar() {
    return Row(
      children: [
        GestureDetector(
          onTap: controller.reset,
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 10,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 18,
              color: Color(0xFF1A1A2E),
            ),
          ),
        ),
        SizedBox(width: 16),
        Text(
          'HASIL BMI',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A1A2E),
          ),
        ),
      ],
    );
  }

  Widget _buildResultCard(
    double bmi,
    String category,
    String description,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withValues(alpha: 0.75)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.4),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 52),
          SizedBox(height: 16),
          Text(
            bmi.toStringAsFixed(1),
            style: TextStyle(
              fontSize: 64,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              height: 1.0,
            ),
          ),

          SizedBox(height: 8),
          Text(
            'Indeks Massa Tubuh',
            style: TextStyle(fontSize: 13, color: Colors.white70),
          ),

          SizedBox(height: 16),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              category,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            description,
            style: TextStyle(fontSize: 13, color: Colors.white, height: 1.6),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildDetailCard(Color color) {
    final result = controller.lastResult;
    if (result == null) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 20,
            offset: Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Detail Perhitungan',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A2E),
            ),
          ),

          SizedBox(height: 16),

          _detailRow(Icons.height_rounded, 'Tinggi Badan', '${result.height} cm'),
          const Divider(height: 20, color: Color(0xFFF0F0F5)),
          _detailRow(Icons.fitness_center_rounded, 'Berat Badan', '${result.weight} kg'),
          const Divider(height: 20, color: Color(0xFFF0F0F5)),
          _detailRow(
            Icons.calculate_rounded,
            'Rumus',
            'BB / (TB/100)²',
          ),
          const Divider(height: 20, color: Color(0xFFF0F0F5)),
          _detailRow(
            Icons.monitor_weight_rounded,
            'Hasil BMI',
            result.bmi.toStringAsFixed(1),
            valueColor: color,
          ),
        ],
      ),
    );
  }

  Widget _detailRow(IconData icon, String label, String value, {Color? valueColor}) {
    return Row(
      children: [
        Icon(icon, size: 18, color: const Color(0xFF8A8A9A)),
        SizedBox(width: 10,),
        Expanded(child: Text(label, style: TextStyle(fontSize: 13, color: Color(0xFF8A8A9A)),)),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: valueColor ?? const Color(0xFF1A1A2E),
          ),
        ),
      ],
    );
  }

    Widget _buildBackButton() {
    return OutlinedButton(
      onPressed: controller.reset,
      style: OutlinedButton.styleFrom(
        foregroundColor: const Color(0xFF6C63FF),
        side: const BorderSide(color: Color(0xFF6C63FF), width: 2),
        padding: const EdgeInsets.symmetric(vertical: 18),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.refresh_rounded, size: 22),
          SizedBox(width: 10),
          Text(
            'Hitung Ulang',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
