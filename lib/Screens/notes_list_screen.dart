import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import 'add_note_screen.dart';

List _notesList = [];

class NotesListScreen extends StatefulWidget {
  const NotesListScreen({super.key});

  @override
  State<NotesListScreen> createState() => _NotesListScreenState();
}

class _NotesListScreenState extends State<NotesListScreen> {
  // 1. استخدمنا القائمة العادية التي عملت معك بدون أخطاء حمراء!


  String _getCurrentDate() {
    final now = DateTime.now();
    return "${now.year}/${now.month}/${now.day}";
  }

  String _getCurrentTime() {
    final now = DateTime.now();
    return "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : const Color(0xFFF9F9F9),
      appBar: AppBar(
        title: const Text('سجل الملاحظات', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: isDark ? Colors.white : Colors.black87,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle, color: AppColors.primaryOrange, size: 28),
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddNoteScreen()),
              );
              if (result != null && result.toString().isNotEmpty) {
                setState(() {
                  // حفظ الملاحظة كخريطة بيانات
                  _notesList.add({
                    'text': result.toString(),
                    'date': _getCurrentDate(),
                    'time': _getCurrentTime(),
                  });
                });
              }
            },
          ),
        ],
      ),
      body: _notesList.isEmpty
          ? Center(child: Text('لا توجد ملاحظات حالياً', style: TextStyle(color: Colors.grey[500])))
          : ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: _notesList.length,
        itemBuilder: (context, index) {
          // استخراج الملاحظة لتسهيل كتابتها
          final note = _notesList[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkFieldColor : Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 5,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            note['date'].toString(), // 2. أضفنا toString() للأمان
                            style: const TextStyle(fontSize: 11, color: AppColors.primaryOrange, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            note['time'].toString(),
                            style: const TextStyle(fontSize: 11, color: AppColors.primaryOrange, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        note['text'].toString(),
                        style: TextStyle(
                          fontSize: 15,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                // زر التعديل (القلم)
                GestureDetector(
                  onTap: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AddNoteScreen(initialNote: note['text'].toString()),
                      ),
                    );
                    if (result != null && result.toString().isNotEmpty) {
                      setState(() {
                        _notesList[index]['text'] = result.toString();
                      });
                    }
                  },
                  child: const Icon(Icons.edit, color: Colors.blue, size: 22),
                ),
                const SizedBox(width: 16),
                // زر الحذف (سلة المهملات)
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _notesList.removeAt(index);
                    });
                  },
                  child: const Icon(Icons.delete, color: Colors.red, size: 22),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

