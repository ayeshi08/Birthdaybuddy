import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// Define HeadColor somewhere globally in your app
class HeadColor {
  static const Color secondary = Color(0xFF6C63FF);  // Example purple color
}

class HelpPage extends StatelessWidget {
  const HelpPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: HeadColor.secondary,
        title: Text(
          'Help & Guide',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.all(16.w),
        children: const [
          HelpSection(
            title: '🎂 Adding a Birthday',
            description:
            'To add a birthday, tap the "+" button on the home screen. Fill in the name, date, and time to get reminded.',
          ),
          HelpSection(
            title: '🔔 Setting Reminder Time',
            description:
            'You can set the time to be reminded. Tap the clock icon while adding or editing a reminder.',
          ),
          HelpSection(
            title: '🗑️ Deleting a Reminder',
            description:
            'Long press on a birthday entry and select "Delete" or tap the trash icon.',
          ),
          HelpSection(
            title: '📲 Notification Settings',
            description:
            'Make sure notifications are enabled in your device settings for this app.',
          ),
          HelpSection(
            title: '📞 Contact / Feedback',
            description:
            'Have questions or suggestions? Email us at: support@yourapp.com',
          ),
        ],
      ),
    );
  }
}

class HelpSection extends StatelessWidget {
  final String title;
  final String description;

  const HelpSection({
    Key? key,
    required this.title,
    required this.description,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: HeadColor.secondary,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            description,
            style: TextStyle(
              fontSize: 15.sp,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
