import 'package:flutter/material.dart';
import '../core/app_colors.dart';

// متغيرات عامة لحفظ بيانات المشرف في الذاكرة طوال عمل التطبيق
String globalSupervisorFirstName = '';
String globalSupervisorLastName = '';
String globalSupervisorEmail = '';
bool globalSupervisorNotifications = true;

class SupervisorAccountScreen extends StatefulWidget {
  const SupervisorAccountScreen({super.key});

  @override
  State<SupervisorAccountScreen> createState() => _SupervisorAccountScreenState();
}

class _SupervisorAccountScreenState extends State<SupervisorAccountScreen> {
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _emailController;
  late bool _isNotificationsEnabled;

  @override
  void initState() {
    super.initState();
    _firstNameController = TextEditingController(text: globalSupervisorFirstName);
    _lastNameController = TextEditingController(text: globalSupervisorLastName);
    _emailController = TextEditingController(text: globalSupervisorEmail);
    _isNotificationsEnabled = globalSupervisorNotifications;
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(

        appBar: AppBar(
          title: const Text(
            'حساب المشرف',
            style: TextStyle(fontWeight: FontWeight.bold),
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
              // 1. الاسم الأول
              _buildLabel('الاسم الأول', isDark),
              const SizedBox(height: 8),
              _buildTextField(
                controller: _firstNameController,
                hint: 'أدخل الاسم الأول للمشرف',
                icon: Icons.person_outline,
                isDark: isDark,
              ),
              const SizedBox(height: 18),

              // 2. الاسم الأخير
              _buildLabel('الاسم الأخير', isDark),
              const SizedBox(height: 8),
              _buildTextField(
                controller: _lastNameController,
                hint: 'أدخل الاسم الأخير للمشرف',
                icon: Icons.person_outline,
                isDark: isDark,
              ),
              const SizedBox(height: 18),

              // 3. البريد الإلكتروني
              _buildLabel('البريد الإلكتروني', isDark),
              const SizedBox(height: 8),
              _buildTextField(
                controller: _emailController,
                hint: 'example@email.com',
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                isDark: isDark,
              ),
              const SizedBox(height: 24),

              // 4. بطاقة زر التفعيل (Switch Button)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkFieldColor : Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'إشعارات البريد الإلكتروني',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _isNotificationsEnabled
                                ? 'سيتم إرسال إشعارات على إيميل المشرف'
                                : 'الإشعارات متوقفة حالياً',
                            style: TextStyle(
                              fontSize: 12,
                              color: isDark ? Colors.white60 : Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: _isNotificationsEnabled,
                      activeThumbColor: AppColors.primaryOrange,
                      onChanged: (value) {
                        setState(() {
                          _isNotificationsEnabled = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 36),

              // 5. زر الحفظ
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryOrange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () {
                    final firstName = _firstNameController.text.trim();
                    final lastName = _lastNameController.text.trim();
                    final email = _emailController.text.trim();

                    // إخفاء أي رسالة تنبيه سابقة قبل عرض الجديدة
                    ScaffoldMessenger.of(context).hideCurrentSnackBar();

                    // 1. التحقق من أن جميع الحقول معبّأة
                    if (firstName.isEmpty || lastName.isEmpty || email.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('الرجاء تعبئة جميع الحقول المطلوبة'),
                          backgroundColor: Colors.redAccent,
                        ),
                      );
                      return; // يوقف الكود هنا ولا يحفظ ولا يغلق الشاشة
                    }

                    // 2. التحقق المبدئي من صيغة البريد الإلكتروني
                    if (!email.contains('@') || !email.contains('.')) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('الرجاء إدخال بريد إلكتروني صحيح'),
                          backgroundColor: Colors.redAccent,
                        ),
                      );
                      return;
                    }

                    // 3. الحفظ فقط إذا كانت كل البيانات صحيحة
                    globalSupervisorFirstName = firstName;
                    globalSupervisorLastName = lastName;
                    globalSupervisorEmail = email;
                    globalSupervisorNotifications = _isNotificationsEnabled;

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('تم حفظ بيانات المشرف بنجاح'),
                        backgroundColor: Colors.green,
                      ),
                    );
                    Navigator.pop(context);
                  },
                  child: const Text(
                    'حفظ التغييرات',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text, bool isDark) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.bold,
        color: isDark ? Colors.white : Colors.black87,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    required bool isDark,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: isDark ? Colors.white38 : Colors.black38),
        prefixIcon: Icon(icon, color: AppColors.primaryOrange),
        filled: true,
        fillColor: isDark ? AppColors.darkFieldColor : Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
    );
  }
}