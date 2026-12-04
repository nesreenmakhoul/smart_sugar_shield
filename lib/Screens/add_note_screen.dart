import 'package:flutter/material.dart';
import '../core/app_colors.dart';

class AddNoteScreen extends StatefulWidget {
  final String? initialNote; // لاستقبال الملاحظة القديمة في حال أردنا تعديلها

  const AddNoteScreen({super.key, this.initialNote});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  late TextEditingController _noteController;

  @override
  void initState() {
    super.initState();
    // إذا كان هناك ملاحظة سابقة (وضع التعديل)، نعرضها في الحقل، وإلا نتركه فارغاً
    _noteController = TextEditingController(text: widget.initialNote ?? '');
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : const Color(0xFFF9F9F9),
      appBar: AppBar(
        title: Text(
          widget.initialNote != null ? 'تعديل الملاحظة' : 'إضافة ملاحظة',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: isDark ? Colors.white : Colors.black87,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'تفاصيل الملاحظة',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black87),
            ),
            const SizedBox(height: 10),

            // حقل النص المخصص للملاحظات الطويلة
            TextField(
              controller: _noteController,
              textAlign: TextAlign.right, // الكتابة من اليمين
              textDirection: TextDirection.rtl, // دعم العربية
              maxLines: 8, // جعل الحقل كبيراً ليستوعب 8 أسطر
              decoration: InputDecoration(
                hintText: 'اكتب ملاحظتك هنا (مثال: شعرت بدوار بعد الغداء...)',
                hintStyle: TextStyle(color: isDark ? Colors.white38 : Colors.black38),
                filled: true,
                fillColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.all(20),
              ),
            ),
            const SizedBox(height: 40),

            // زر الحفظ
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryOrange,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 0,
                ),
                onPressed: () {
                  // نرسل النص الجديد للشاشة الرئيسية عند الحفظ
                  Navigator.pop(context, _noteController.text);
                },
                child: const Text('حفظ الملاحظة', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}