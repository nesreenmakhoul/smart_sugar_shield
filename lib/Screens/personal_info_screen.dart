import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/custom_primary_button.dart';

class PersonalInfoScreen extends StatefulWidget {
  const PersonalInfoScreen({super.key});

  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends State<PersonalInfoScreen> {
  final _formKey = GlobalKey<FormState>();

  String? _selectedGender;
  DateTime? _selectedDate;
  String? _selectedRegion;


  final TextEditingController _dateController = TextEditingController();


  final List<String> _governorates = [
    'العاصمة عمان', 'إربد', 'الزرقاء', 'المفرق', 'عجلون', 'جرش',
    'البلقاء', 'مأدبا', 'الكرك', 'الطفيلة', 'معان', 'العقبة'
  ];

  @override
  void dispose() {
    _dateController.dispose();
    super.dispose();
  }


  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 5)),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primaryOrange,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;

        _dateController.text = "${picked.year}/${picked.month}/${picked.day}";
      });
    }
  }

  void _nextStep() {
    if (_formKey.currentState!.validate() && _selectedGender != null) {

      debugPrint('البيانات: $_selectedGender, ${_dateController.text}, $_selectedRegion');
    } else if (_selectedGender == null) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء اختيار الجنس')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: isDark ? Colors.white : AppColors.textColor,
              textDirection: TextDirection.ltr,
            ),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          const SizedBox(width: 8),
        ],
        iconTheme: IconThemeData(color: isDark ? Colors.white : AppColors.textColor)  ,
      ),
      body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                   Text(
                      'المعلومات الشخصية',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : AppColors.textColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 40),

                    Text(
                      'الجنس',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : AppColors.textColor,
                    ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => _selectedGender = 'ذكر'),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              decoration: BoxDecoration(
                                color: _selectedGender == 'ذكر'
                                    ? AppColors.primaryOrange
                                    : (isDark ? AppColors.darkFieldColor : AppColors.fieldColor),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                'ذكر',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: _selectedGender == 'ذكر'
                                      ? Colors.white
                                      : (isDark ? Colors.white : AppColors.textColor),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => _selectedGender = 'أنثى'),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              decoration: BoxDecoration(
                                color: _selectedGender == 'أنثى'
                                    ? AppColors.primaryOrange
                                    : (isDark ? AppColors.darkFieldColor : AppColors.fieldColor),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                'أنثى',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: _selectedGender == 'أنثى'
                                      ? Colors.white
                                      : (isDark ? Colors.white : AppColors.textColor),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),

                    const Text(
                      'تاريخ الميلاد',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    CustomTextField(
                      controller: _dateController,
                      hintText: 'اختر تاريخ الميلاد',
                      readOnly: true,
                      onTap: () => _selectDate(context),
                      suffixIcon: const Icon(Icons.calendar_today, color: AppColors.primaryOrange),
                      validator: (value) => value!.isEmpty ? 'الرجاء اختيار تاريخ الميلاد' : null,
                    ),
                    const SizedBox(height: 25),

                    const Text(
                      'المحافظة',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedRegion,
                      style: TextStyle(
                        color: isDark ? Colors.white : AppColors.textColor,
                        fontSize: 16,
                      ),
                      decoration: InputDecoration(
                        hintText: 'اختر المحافظة',
                        hintStyle: TextStyle(
                          color: isDark ? Colors.white54 : const Color(0xFF666666),
                        ),
                        filled: true,
                        fillColor: isDark ? AppColors.darkFieldColor : AppColors.fieldColor,                        contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.primaryOrange),
                      dropdownColor: isDark ? AppColors.darkFieldColor : AppColors.fieldColor,
                      borderRadius: BorderRadius.circular(20),
                      items: _governorates.map((String region) {
                        return DropdownMenuItem<String>(
                          value: region,
                          child: Text(region),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          _selectedRegion = newValue;
                        });
                      },
                      validator: (value) => value == null ? 'الرجاء اختيار المحافظة' : null,
                    ),
                    const SizedBox(height: 50),

                    CustomPrimaryButton(
                      text: 'التالي',
                      onPressed: _nextStep,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
  }
}