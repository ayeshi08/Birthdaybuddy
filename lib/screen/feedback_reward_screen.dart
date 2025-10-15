import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:math';

class FeedbackRewardPage extends StatefulWidget {
  final int rating;

  const FeedbackRewardPage({Key? key, required this.rating}) : super(key: key);

  @override
  _FeedbackRewardPageState createState() => _FeedbackRewardPageState();
}

class _FeedbackRewardPageState extends State<FeedbackRewardPage> {
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));

    // Show confetti only for 4 or 5 stars
    if (widget.rating >= 4) {
      _confettiController.play();
    }
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isPositive = widget.rating >= 4;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Thank You!',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 20.sp,
          ),
        ),
        automaticallyImplyLeading: false,
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          if (isPositive)
            ConfettiWidget(
              confettiController: _confettiController,
              blastDirection: pi / 2,
              emissionFrequency: 0.05,
              numberOfParticles: 20,
              maxBlastForce: 20,
              minBlastForce: 5,
              gravity: 0.3,
              shouldLoop: false,
            ),
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.feedback_outlined,
                    size: 80.sp,
                    color: Colors.deepPurple,
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    'Thank you for your feedback!',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onBackground,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    isPositive
                        ? 'We appreciate your kind words!'
                        : 'Thanks for helping us improve the app.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 16.sp,
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                    ),
                  ),
                  SizedBox(height: 30.h),
                  ElevatedButton.icon(
                    icon: Icon(Icons.home, size: 20.sp),
                    label: Text(
                      'Back to Home',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 16.sp,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 14.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Theme.of(context).colorScheme.onPrimary,
                    ),
                    onPressed: () {
                      Navigator.popUntil(context, (route) => route.isFirst);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
