import 'package:birthbuddy/Theme/head_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive/hive.dart';
import 'package:lottie/lottie.dart';
import 'package:animated_text_kit/animated_text_kit.dart';

import '../model/birthday.dart';
import '../provider/splash_provider.dart';
import 'home_screen.dart';

class SplashScreen extends ConsumerWidget {
  final Box<Birthday> birthdayBox;
  const SplashScreen(this.birthdayBox, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final splashCompleted = ref.watch(splashProvider);

    // Listen for splash complete state
    ref.listen<bool>(splashProvider, (previous, next) {
      if (next == true) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => HomeScreen(birthdayBox: birthdayBox)),
        );
      }
    });

    // Trigger splash delay
    ref.read(splashProvider.notifier).completeSplash();

    return Scaffold(
      body: Stack(
        children: [
          // 🔮 Full-screen animated gradient background
          Positioned.fill(
            child: Lottie.asset(
              'assets/images/splash.json', // Replace with particle or other animation if you want
              fit: BoxFit.cover,
              repeat: true,
            ),
          ),

          // ✨ Foreground content (centered)
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 🔠 Typing animation
                AnimatedOpacity(
                  opacity: splashCompleted ? 1.0 : 1.0,
                  duration: const Duration(seconds: 1),
                  child: DefaultTextStyle(
                    style: TextStyle(
                      fontSize: 36.sp,
                      fontWeight: FontWeight.bold,
                      color: HeadColor.secondary,
                      shadows: [
                        Shadow(
                          blurRadius: 8.0,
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
                        ),
                      ],
                      totalRepeatCount: 1,
                      isRepeatingAnimation: false,
                    ),
                  ),
                ),

                SizedBox(height: 10.h),

                Text(
                  "Never miss a birthday again",
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: HeadColor.secondary.withOpacity(0.8),
                    fontWeight: FontWeight.w900,
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
