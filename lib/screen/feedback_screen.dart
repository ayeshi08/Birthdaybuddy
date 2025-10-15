import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import 'feedback_reward_screen.dart';

Future<String> getDeviceId() async {
  final prefs = await SharedPreferences.getInstance();
  String? deviceId = prefs.getString('device_id');

  if (deviceId == null) {
    deviceId = const Uuid().v4(); // Generate new UUID
    await prefs.setString('device_id', deviceId);
  }

  return deviceId;
}

class FeedbackPage extends StatefulWidget {
  const FeedbackPage({Key? key}) : super(key: key);

  @override
  _FeedbackPageState createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  int _rating = 0;
  String? _emoji;
  bool _showEmoji = false;
  bool _submitted = false;
  final TextEditingController _feedbackController = TextEditingController();

  final List<String> emojis = ["😠", "😐", "🙂", "😊", "🤩"];

  void _submitFeedback() async {
    if (_rating == 0 || _feedbackController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please provide rating and feedback')),
      );
      return;
    }

    setState(() => _submitted = true);

    try {
      final deviceId = await getDeviceId();

      await FirebaseFirestore.instance.collection('feedbacks').add({
        'rating': _rating,
        'message': _feedbackController.text,
        'deviceId': deviceId,
        'timestamp': Timestamp.now(),
      });

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => FeedbackRewardPage(rating: _rating),
        ),
      );
    } catch (e) {
      setState(() => _submitted = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to send feedback, try again')),
      );
    }
  }

  void _handleRating(int index) {
    setState(() {
      _rating = index + 1;
      _emoji = emojis[index];
      _showEmoji = true;
    });

    Timer(const Duration(milliseconds: 1200), () {
      if (mounted) {
        setState(() => _showEmoji = false);
      }
    });
  }

  Widget _buildStarRating() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        return IconButton(
          icon: Icon(
            index < _rating ? Icons.star : Icons.star_border,
            color: Colors.amber,
            size: 36.sp,
          ),
          onPressed: () => _handleRating(index),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Feedback',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 18.sp,
          ),
        ),
      ),
      body: _submitted
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 10.h),
            Text(
              'How was your experience?',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10.h),

            // Emoji animation
            AnimatedOpacity(
              opacity: _showEmoji ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 300),
              child: Text(
                _emoji ?? '',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 40.sp,
                ),
              ),
            ),
            SizedBox(height: 10.h),

            // Star Rating
            _buildStarRating(),
            SizedBox(height: 20.h),

            // Feedback input
            TextField(
              controller: _feedbackController,
              maxLines: 6,
              decoration: InputDecoration(
                hintText: 'Tell us what you liked or what to improve...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              style: TextStyle(
                fontFamily: 'Poppins',
              ),
            ),
            SizedBox(height: 20.h),

            // Submit button
            ElevatedButton.icon(
              icon: const Icon(Icons.send),
              label: Text(
                'Submit Feedback',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16.sp,
                ),
              ),
              style: ElevatedButton.styleFrom(
                padding:
                EdgeInsets.symmetric(horizontal: 24.w, vertical: 14.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              onPressed: _submitted ? null : _submitFeedback,
            ),
            SizedBox(height: 30.h),
            const Divider(),
            SizedBox(height: 10.h),
            Text(
              'Need more help?',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 14.sp,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              'Contact us at: support@yourapp.com',
              style: TextStyle(
                fontFamily: 'Poppins',
                color: Colors.blueGrey,
                fontSize: 13.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
