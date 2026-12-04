import 'package:flutter/material.dart';

// 1. قمنا بتعريف "قالب" يحتوي على الأشياء الأربعة التي ستتغير ديناميكياً
class BloodSugarStatus {
  final String statusText;      // (مثال: في النطاق الآمن)
  final String message;         // (مثال: أحسنت! مستوى السكر...)
  final Color cardColor;        // لون خلفية البطاقة
  final IconData faceIcon;      // تعبير وجه الدرع

  BloodSugarStatus({
    required this.statusText,
    required this.message,
    required this.cardColor,
    required this.faceIcon,
  });


  static BloodSugarStatus getStatus(int glucoseLevel) {


    if (glucoseLevel < 54) {
      return BloodSugarStatus(
        statusText: 'منخفض جداً ',
        message: 'تنبيه طارئ! يجب تناول سكريات سريعة الامتصاص فوراً.',
        cardColor: const Color(0xFFD32F2F),
        faceIcon: Icons.sentiment_very_dissatisfied,
      );
    }

    else if (glucoseLevel >= 54 && glucoseLevel < 70) {
      return BloodSugarStatus(
        statusText: 'منخفض',
        message: 'مستوى السكر منخفض جداً، يرجى الانتباه وتناول شيء حلو.',
        cardColor: const Color(0xFFF5A700),
        faceIcon: Icons.sentiment_dissatisfied,
      );
    }

    else if (glucoseLevel >= 70 && glucoseLevel < 80) {
      return BloodSugarStatus(
        statusText: 'يميل للإنخفاض',
        message: 'السكر يميل للانخفاض، راقب قراءاتك القادمة.',
        cardColor: const Color(0xFFFFB74D),
        faceIcon: Icons.sentiment_neutral,
      );
    }

    else if (glucoseLevel >= 80 && glucoseLevel <= 140) {
      return BloodSugarStatus(
        statusText: 'في النطاق الآمن',
        message: 'أحسنت! مستوى السكر لديك مطمئن.',
        cardColor: const Color(0xFF4CAF50),
        faceIcon: Icons.sentiment_very_satisfied,
      );
    }

    else if (glucoseLevel > 140 && glucoseLevel <= 180) {
      return BloodSugarStatus(
        statusText: 'مرتفع',
        message: 'السكر مرتفع قليلاً، التزم بشرب الماء وحركتك.',
        cardColor: const Color(0xFF13CEDF),
        faceIcon: Icons.sentiment_neutral,
      );
    }

    else {
      return BloodSugarStatus(
        statusText: 'مرتفع جداً',
        message: 'تنبيه! مستوى السكر مرتفع جداً، يرجى أخذ الجرعة واستشارة الطبيب.',
        cardColor: const Color(0xFF6B1A9A),
        faceIcon: Icons.sentiment_dissatisfied_outlined,
      );
    }
  }
}