import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive/hive.dart';
import 'package:lottie/lottie.dart';
import 'package:animated_text_kit/animated_text_kit.dart';

import '../Theme/head_color.dart';
import '../model/birthday.dart';
import '../provider/splash_provider.dart';
import 'home_screen.dart';

class SplashScreen extends ConsumerWidget {
  final Box<Birthday> birthdayBox;

  const SplashScreen(this.birthdayBox, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final splashCompleted = ref.watch(splashProvider);

    // Navigate to HomeScreen when splash completes
    ref.listen<bool>(splashProvider, (previous, next) {
      if (next) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (_) => HomeScreen(birthdayBox: birthdayBox),
          ),
        );
      }
    });

    // Trigger the splash delay (once)
    ref.read(splashProvider.notifier).completeSplash();

    return Scaffold(
      body: Stack(
        children: [
          // 🔮 Animated Lottie background
          Positioned.fill(
            child: Lottie.asset(
              'assets/images/splash.json', // ensure path is correct
              fit: BoxFit.cover,
              repeat: true,
            ),
          ),

          // ✨ Foreground content
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 🎉 Animated app name
                DefaultTextStyle(
                  style: TextStyle(
                    fontSize: 36.sp,
                    fontWeight: FontWeight.w700, // bold
                    fontFamily: 'Poppins',
                    color: HeadColor.secondary,
                    shadows: [
                      Shadow(
                        blurRadius: 8,
                        color: HeadColor.primary,
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),
                  child: AnimatedTextKit(
                    animatedTexts: [
                      TypewriterAnimatedText(
                        'BirthBuddy',
                        speed: Duration(milliseconds: 130),
                        textStyle: TextStyle(
                          fontSize: 36.sp,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Poppins',
                          color: HeadColor.secondary,
                        ),
                      ),
                    ],
                    totalRepeatCount: 1,
                    isRepeatingAnimation: false,
                  ),
                ),

                SizedBox(height: 12.h),

                // ✏️ Tagline
                Text(
                  "Never miss a birthday again",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400, // regular
                    fontFamily: 'Poppins',
                    color: HeadColor.secondary.withOpacity(0.8),
                    letterSpacing: 0.5,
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
