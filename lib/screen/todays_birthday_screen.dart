import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TodaysBirthdayScreen extends StatelessWidget {
  const TodaysBirthdayScreen({super.key});

  // Simulated placeholder birthdays (replace with your actual logic)
  final List<String> todayBirthdays = const [
    // 'Alice',
    // 'Bob',
    // Add actual data here...
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Today\'s Birthdays',
          style: TextStyle(fontSize: 20.sp),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: todayBirthdays.isEmpty
            ? Center(
          child: Text(
            'No birthdays today 🎉',
            style: TextStyle(fontSize: 18.sp, color: Colors.grey[600]),
          ),
        )
            : ListView.separated(
          itemCount: todayBirthdays.length,
          separatorBuilder: (_, __) => Divider(),
          itemBuilder: (context, index) {
            final name = todayBirthdays[index];
            return ListTile(
              leading: CircleAvatar(
                child: Icon(Icons.cake, color: Colors.white),
                backgroundColor: Colors.purple,
              ),
              title: Text(
                name,
                style: TextStyle(fontSize: 16.sp),
              ),
              subtitle: Text("🎉 Wish them a happy birthday!"),
              trailing: Icon(Icons.chevron_right),
              onTap: () {
                // TODO: Navigate to birthday detail screen if needed
              },
            );
          },
        ),
      ),
    );
  }
}
