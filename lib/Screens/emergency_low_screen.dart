import 'package:flutter/material.dart';
import '../widgets/shield_painter.dart';

class EmergencyLowScreen extends StatelessWidget {
  const EmergencyLowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          // درجة أحمر أوضح وأقوى لإبراز النص الأبيض بوضوح
          backgroundColor: const Color(0xFFE53935),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 1. شارة "حالة حرجة"
                  Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.warning_amber_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                          SizedBox(width: 6),
                          Text(
                            'حالة حرجة',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // 2. العنوان + الدرع
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          CustomPaint(
                            size: const Size(76, 92),
                            painter: ShieldBorderPainter(),
                          ),
                          const SizedBox(
                            width: 76,
                            height: 92,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(height: 8),
                                Icon(
                                  Icons.favorite,
                                  color: Colors.white,
                                  size: 16,
                                ),
                                SizedBox(height: 4),
                                Icon(
                                  Icons.sentiment_very_dissatisfied,
                                  color: Colors.black87,
                                  size: 34,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'مستوى السكّر\nمنخفض جداً!',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                height: 1.25,
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              'سنرفعه معًا — اتّبع الخطوات التالية.',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // 3. بطاقات الخطوات الأربع
                  _buildStepCard(
                    icon: Icons.cookie_outlined,
                    title: 'الخطوة 1 • تناول سكّرًا سريع المفعول',
                    description:
                    'تناول 15 غرامًا من الكربوهيدرات السريعة، مثل العصير أو أقراص الجلوكوز أو الحلوى.',
                  ),
                  const SizedBox(height: 12),

                  _buildStepCard(
                    icon: Icons.timer_outlined,
                    title: 'الخطوة 2 • انتظر 15 دقيقة',
                    description:
                    'ابقَ هادئًا واجلس في مكان آمن، وأخبر شخصًا بالغًا قريبًا منك.',
                  ),
                  const SizedBox(height: 12),

                  _buildStepCard(
                    icon: Icons.monitor_heart_outlined,
                    title: 'الخطوة 3 • تحقّق من القراءة مجددًا',
                    description:
                    'راجع قراءة التطبيق أو افحص بالوخز للتأكد من أن السكّر بدأ يرتفع.',
                  ),
                  const SizedBox(height: 12),

                  _buildStepCard(
                    icon: Icons.refresh_rounded,
                    title: 'الخطوة 4 • كرّر عند الحاجة',
                    description:
                    'إذا بقيت القراءة أقل من 70، كرّر الخطوة الأولى.',
                  ),

                  const SizedBox(height: 26),

                  // 4. زر "أشعر بتحسن الآن" بدون علامة الصح
                  SizedBox(
                    height: 58,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFFE53935),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text(
                        'أشعر بتحسن الآن',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStepCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        // خلفية داكنة شفافة بدل البيضاء لتعطي تبايناً عالياً مع النص الأبيض
        color: Colors.black.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: const Color(0xFFE53935),
              size: 26,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  description,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w500,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}