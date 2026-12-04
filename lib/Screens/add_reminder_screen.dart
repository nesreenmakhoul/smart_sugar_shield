import 'package:flutter/material.dart';
import '../core/app_colors.dart';
class AddReminderScreen extends StatefulWidget {
  const AddReminderScreen({super.key});

  @override
  State<AddReminderScreen> createState() => _AddReminderScreenState();
}

class _AddReminderScreenState extends State<AddReminderScreen> {

  TimeOfDay _selectedTime = TimeOfDay.now();
  final TextEditingController _noteController = TextEditingController();
// متغيرات أيام الأسبوع
  final List<String> _days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
  final List<String> _dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  // حالة الأيام (افتراضياً سنجعل يوم الجمعة مختاراً كما في صورتك)
  List<bool> _selectedDays = [false, false, false, false, true, false, false];

  // دالة ذكية لكتابة النص بناءً على الأيام المحددة
  String _getSelectedDaysText() {
    if (_selectedDate != null) {
      return "${_selectedDate!.year}/${_selectedDate!.month}/${_selectedDate!.day}"; // عرض التاريخ المختار
    }
    List<String> selected = [];
    for (int i = 0; i < _selectedDays.length; i++) {
      if (_selectedDays[i]) selected.add(_dayNames[i]);
    }
    if (selected.isEmpty) return "No days selected";
    if (selected.length == 7) return "Every day";
    return "Every ${selected.join(', ')}";
  }

  DateTime? _selectedDate; // متغير لحفظ التاريخ المختار

  // دالة فتح التقويم لاختيار التاريخ
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(), // يمنع اختيار تاريخ بالماضي
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primaryOrange,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        // تصفير أيام الأسبوع إذا اختار تاريخاً محدداً لكي لا يحدث تعارض
        _selectedDays = List.generate(7, (index) => false);
      });
    }
  }



  // دالة فتح ساعة الهاتف لاختيار الوقت
  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primaryOrange, // لون أجزاء الساعة
              onPrimary: Colors.white,
              onSurface: Colors.black87,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : const Color(0xFFF9F9F9),
      appBar: AppBar(
        title: const Text('إضافة تذكير', style: TextStyle(fontWeight: FontWeight.bold)),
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
            // 1. قسم اختيار الوقت (زر كبير وأنيق)
            Center(
              child: GestureDetector(
                onTap: () => _selectTime(context),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.primaryOrange.withValues(alpha: 0.5), width: 2),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4)),
                    ],
                  ),
                  child: Column(
                    children: [
                      const Text('اضغط لتحديد الوقت', style: TextStyle(fontSize: 14, color: Colors.grey)),
                      const SizedBox(height: 8),
                      Text(
                        _selectedTime.format(context),
                        style: const TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryOrange,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),

            // 2. حقل كتابة الملاحظة
            Text('عنوان التذكير', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black87)),
            const SizedBox(height: 10),
            TextField(
              controller: _noteController,
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
              decoration: InputDecoration(
                hintText: 'مثال: موعد أخذ دواء السكري...',
                filled: true,
                fillColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              ),
            ),
            const SizedBox(height: 24),

            // 3. خيارات التكرار
            // 3. خيارات التكرار (أيام الأسبوع التفاعلية)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // النص (Every Fri) وأيقونة التقويم
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _getSelectedDaysText(), // يتحدث تلقائياً حسب اختيارك
                        style: TextStyle(
                          fontSize: 18,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                        Icons.calendar_today_outlined,
                        color: isDark ? Colors.white54 : Colors.black54,
                        size: 24,
                      ),
                        onPressed: () => _selectDate(context),
                      )
                    ],
                  ),
                  const SizedBox(height: 24),

                  // صف حروف الأيام (M T W T F S S)
                  Directionality(
                    textDirection: TextDirection.ltr, // لإجبار الأيام على الترتيب من اليسار لليمين
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(7, (index) {
                        bool isSelected = _selectedDays[index];
                        bool isWeekend = index >= 5; // يومي السبت والأحد لتمييز لونهم

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              // عند الضغط، نعكس حالة الاختيار (من محدد إلى غير محدد والعكس)
                              _selectedDays[index] = !_selectedDays[index];
                            });
                          },
                          child: Container(
                            width: 38,
                            height: 38,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              // الدائرة برتقالية عند الاختيار
                              border: isSelected
                                  ? Border.all(color: AppColors.primaryOrange, width: 1.5)
                                  : null,
                            ),
                            child: Text(
                              _days[index],
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                                // توزيع الألوان حسب طلبك
                                color: isSelected
                                    ? AppColors.primaryOrange // لون الحرف إذا تم تحديده
                                    : (index == 4 // 4 هو ترتيب حرف F (الجمعة)
                                    ? Colors.blue
                                    : (index == 5 // 5 هو ترتيب حرف S (السبت)
                                    ? Colors.red
                                    : (isDark ? Colors.white70 : Colors.black87))), // باقي الأيام
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 50),

            // 4. زر الحفظ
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
                  // هنا لاحقاً نربط الكود بقاعدة البيانات لحفظ المنبه

                  final reminderData = {
                    'time': _selectedTime.format(context), // الوقت المختار
                    'title': _noteController.text.isNotEmpty
                        ? _noteController.text
                        : 'تذكير', // إذا ترك الحقل فارغاً نضع كلمة "تذكير"
                  };
                  Navigator.pop(context, reminderData); // للرجوع للشاشة السابقة بعد الحفظ
                },
                child: const Text('حفظ التذكير', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}