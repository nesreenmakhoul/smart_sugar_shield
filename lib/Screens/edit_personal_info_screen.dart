import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../core/app_colors.dart';

// متغيرات عامة لحفظ المعلومات الشخصية في الذاكرة طوال عمل التطبيق
String globalUserFirstName = 'لينا';
String globalUserLastName = '';
String globalUserEmail = '';
String globalUserPhone = '';
DateTime globalUserBirthDate = DateTime(2017, 5, 10);

class EditPersonalInfoScreen extends StatefulWidget {
  const EditPersonalInfoScreen({super.key});

  @override
  State<EditPersonalInfoScreen> createState() => _EditPersonalInfoScreenState();
}

class _EditPersonalInfoScreenState extends State<EditPersonalInfoScreen> {
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _dateController;

  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _firstNameController = TextEditingController(text: globalUserFirstName);
    _lastNameController = TextEditingController(text: globalUserLastName);
    _emailController = TextEditingController(text: globalUserEmail);
    _phoneController = TextEditingController(text: globalUserPhone);
    _selectedDate = globalUserBirthDate;
    _dateController = TextEditingController(
      text: "${_selectedDate.year}/${_selectedDate.month}/${_selectedDate.day}",
    );
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  void _showDatePicker(BuildContext context, bool isDark) {
    DateTime tempDate = _selectedDate;

    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (BuildContext builder) {
        return SizedBox(
          height: 340,
          child: Column(
            children: [
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primaryOrange.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.calendar_month,
                  size: 28,
                  color: AppColors.primaryOrange,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'اختر تاريخ الميلاد',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              Expanded(
                child: CupertinoTheme(
                  data: CupertinoThemeData(
                    textTheme: CupertinoTextThemeData(
                      dateTimePickerTextStyle: TextStyle(
                        color: isDark ? Colors.white : Colors.black87,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  child: CupertinoDatePicker(
                    mode: CupertinoDatePickerMode.date,
                    initialDateTime: _selectedDate,
                    maximumDate: DateTime.now(),
                    minimumYear: 1950,
                    onDateTimeChanged: (DateTime newDate) {
                      tempDate = newDate;
                    },
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryOrange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {
                      setState(() {
                        _selectedDate = tempDate;
                        _dateController.text =
                        "${_selectedDate.year}/${_selectedDate.month}/${_selectedDate.day}";
                      });
                      Navigator.pop(context);
                    },
                    child: const Text(
                      'تأكيد',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'المعلومات الشخصية',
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
                hint: 'أدخل الاسم الأول',
                icon: Icons.person_outline,
                isDark: isDark,
              ),
              const SizedBox(height: 18),

              // 2. الاسم الأخير
              _buildLabel('الاسم الأخير', isDark),
              const SizedBox(height: 8),
              _buildTextField(
                controller: _lastNameController,
                hint: 'أدخل الاسم الأخير',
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
              const SizedBox(height: 18),

              // 4. رقم الهاتف
              _buildLabel('رقم الهاتف', isDark),
              const SizedBox(height: 8),
              _buildTextField(
                controller: _phoneController,
                hint: '07XXXXXXXX',
                icon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
                isDark: isDark,
              ),
              const SizedBox(height: 18),

              // 5. تاريخ الميلاد
              _buildLabel('تاريخ الميلاد', isDark),
              const SizedBox(height: 8),
              TextField(
                controller: _dateController,
                readOnly: true,
                onTap: () => _showDatePicker(context, isDark),
                decoration: InputDecoration(
                  hintText: 'اختر تاريخ الميلاد',
                  hintStyle: TextStyle(color: isDark ? Colors.white38 : Colors.black38),
                  prefixIcon: const Icon(Icons.calendar_today, color: AppColors.primaryOrange),
                  filled: true,
                  fillColor: isDark ? AppColors.darkFieldColor : Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                ),
              ),
              const SizedBox(height: 36),

              // 6. زر حفظ التغييرات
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
                    final phone = _phoneController.text.trim();

                    ScaffoldMessenger.of(context).hideCurrentSnackBar();

                    if (firstName.isEmpty ||
                        lastName.isEmpty ||
                        email.isEmpty ||
                        phone.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('الرجاء تعبئة جميع الحقول المطلوبة'),
                          backgroundColor: Colors.redAccent,
                        ),
                      );
                      return;
                    }

                    if (!email.contains('@') || !email.contains('.')) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('الرجاء إدخال بريد إلكتروني صحيح'),
                          backgroundColor: Colors.redAccent,
                        ),
                      );
                      return;
                    }

                    // حفظ التعديلات
                    globalUserFirstName = firstName;
                    globalUserLastName = lastName;
                    globalUserEmail = email;
                    globalUserPhone = phone;
                    globalUserBirthDate = _selectedDate;

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('تم حفظ المعلومات الشخصية بنجاح'),
                        backgroundColor: Colors.green,
                      ),
                    );
                    Navigator.pop(context, true);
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