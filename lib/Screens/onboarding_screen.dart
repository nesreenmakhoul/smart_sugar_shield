import 'package:flutter/material.dart';
import 'login_screen.dart';
import '../core/app_colors.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: SafeArea(
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 30.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.shield_outlined,
                      color: AppColors.primaryOrange,
                      size: 43,
                    ),
                    SizedBox(width: 20),
                    Text(
                      'Smart Sugar Shield',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Serif',
                        color: isDark ? Colors.white : AppColors.textColor,
                      ),
                    ),
                  ],
                ),

                const Spacer(flex: 1),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF3D2C23) : AppColors.badgeColor,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.favorite_border,
                        size: 26,
                        color: AppColors.primaryOrange,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'للأطفال المصابين بالسكّري من النوع الأول',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w600,
                            color: isDark ? Colors.white : AppColors.textColor,
                        ),
                      ),
                    ],
                  ),
                ),
                ),
                const SizedBox(height: 50),
                RichText(
                  textAlign: TextAlign.right,
                  textDirection: TextDirection.rtl,
                  text: TextSpan(
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      height: 1.5,
                      fontFamily: 'Cairo',
                    ),
                    children: [
                       TextSpan(
                        text: 'نُراقب، نطمئن، ونحمي\n',
                        style: TextStyle(color: isDark ? const Color(0xFFFFB74D) : AppColors.textOrange),
                      ),
                      TextSpan(
                        text: 'أبطالنا الصغار ',
                        //style: TextStyle(color: AppColors.textBrown),
                        style: TextStyle(color: isDark ? Colors.white70 : AppColors.textBrown),
                        ),
                      TextSpan(
                        text: ' مع كلّ\nقراءة. ',
                        // style: TextStyle(color: AppColors.textColor),
                        style: TextStyle(
                          color: isDark ? Colors.white : AppColors.textColor,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                Expanded(
                  flex: 5,
                  child: Stack(
                    alignment: Alignment.bottomCenter,
                    clipBehavior: Clip.none,
                    children: [
                      Positioned(
                        bottom: 50,
                        child: Transform.scale(
                          scale: 1.5,
                          child: Image.asset(
                            'assets/images/Smart_child.png',
                            height: 350,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 3,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginScreen(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryOrange,
                            //foregroundColor: Colors.black,
                            foregroundColor: isDark
                                ? Colors.white
                                : Colors.black,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 40,
                              vertical: 20,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            elevation: 6,
                          ),
                          child: const Text(
                            'ابدأ الآن',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
