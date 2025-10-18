import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../model/birthday.dart';
import '../../theme/head_color.dart';

class ReminderTile extends StatelessWidget {
  final Birthday birthday;

  const ReminderTile({Key? key, required this.birthday}) : super(key: key);

  Widget _buildAvatar(Birthday birthday) {
    if (birthday.imagePath != null &&
        birthday.imagePath!.isNotEmpty &&
        File(birthday.imagePath!).existsSync()) {
      return CircleAvatar(
        radius: 28.r,
        backgroundImage: FileImage(File(birthday.imagePath!)),
      );
    } else {
      return CircleAvatar(
        radius: 28.r,
        backgroundColor: HeadColor.secondary,
        child: Text(
          birthday.name[0].toUpperCase(),
          style: TextStyle(fontSize: 20.sp, color: Colors.white),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasReminders = (birthday.customReminders?.isNotEmpty ?? false) ||
        birthday.notifyOptionIndexes.isNotEmpty;

    return Card(
      margin: EdgeInsets.symmetric(vertical: 6.h),
      color: HeadColor.card(context),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      child: ListTile(
        contentPadding: EdgeInsets.all(12.w),
        leading: _buildAvatar(birthday),
        title: Text(
          birthday.name,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: HeadColor.text(context),
          ),
        ),
        subtitle: hasReminders
            ? Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (birthday.notifyOptionIndexes.contains(NotifyOption.oneHourBefore.index))
              Text(
                "🕐 1 hour before",
                style: TextStyle(fontSize: 14.sp, color: Colors.grey.shade700),
              ),
            if (birthday.notifyOptionIndexes.contains(NotifyOption.oneDayBefore.index))
              Text(
                "📆 1 day before",
                style: TextStyle(fontSize: 14.sp, color: Colors.grey.shade700),
              ),
            if ((birthday.customReminders?.isNotEmpty ?? false)) ...[
              for (var reminder in birthday.customReminders!)
                Text(
                  '⏰ ${DateFormat('MMM d').format(reminder.date)} at ${reminder.hour.toString().padLeft(2, '0')}:${reminder.minute.toString().padLeft(2, '0')}',
                  style: TextStyle(fontSize: 14.sp, color: Colors.grey.shade700),
                ),
            ]
          ],
        )
            : Text(
          'No reminders set for this birthday.',
          style: TextStyle(fontSize: 14.sp, color: Colors.grey),
        ),
      ),
    );
  }
}
