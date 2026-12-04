import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import 'add_reminder_screen.dart';

// متغير عام لحفظ التذكيرات (كي لا تُمسح عند الإغلاق)
List globalRemindersList = [];

class RemindersListScreen extends StatefulWidget {
  const RemindersListScreen({super.key});

  @override
  State<RemindersListScreen> createState() => _RemindersListScreenState();
}

class _RemindersListScreenState extends State<RemindersListScreen> {
  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : const Color(0xFFF9F9F9),
      appBar: AppBar(
        title: const Text('التذكيرات', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: isDark ? Colors.white : Colors.black87,
        actions: [
          // زر إضافة تذكير جديد
          IconButton(
            icon: const Icon(Icons.add_circle, color: AppColors.primaryOrange, size: 28),
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddReminderScreen()),
              );
              // إذا عاد ببيانات تذكير، نضيفها للقائمة
              if (result != null && result is Map) {
                setState(() {
                  globalRemindersList.add(result);
                });
              }
            },
          ),
        ],
      ),
      body: globalRemindersList.isEmpty
          ? Center(child: Text('لا توجد تذكيرات حالياً', style: TextStyle(color: Colors.grey[500])))
          : ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: globalRemindersList.length,
        itemBuilder: (context, index) {
          final reminder = globalRemindersList[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkFieldColor : Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                // أيقونة المنبه
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.primaryOrange.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.alarm, color: AppColors.primaryOrange, size: 28),
                ),
                const SizedBox(width: 16),
                // تفاصيل التذكير (الاسم والوقت)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'تذكير',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : Colors.black87,
                            ),
                          ),
                          // الوقت بالبرتقالي
                          Text(
                            reminder['time'].toString(),
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryOrange,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      // عنوان التذكير (باللون الرمادي)
                      Text(
                        reminder['title'].toString(),
                        style: TextStyle(
                          fontSize: 13,
                          color: isDark ? Colors.white70 : Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                // زر لحذف التذكير
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
                  onPressed: () {
                    setState(() {
                      globalRemindersList.removeAt(index);
                    });
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}