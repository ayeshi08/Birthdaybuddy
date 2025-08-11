// lib/utils/notification_helper.dart

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:birthbuddy/model/birthday.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:birthbuddy/main.dart'; // for flutterLocalNotificationsPlugin

Future<void> scheduleBirthdayNotification(Birthday birthday) async {
  final now = DateTime.now();

  // Calculate next birthday date in this or next year
  DateTime nextBirthday = DateTime(
    now.year,
    birthday.birthDate.month,
    birthday.birthDate.day,
    0, 0, 0,
  );

  if (nextBirthday.isBefore(now)) {
    // If birthday already passed this year, use next year
    nextBirthday = DateTime(
      now.year + 1,
      birthday.birthDate.month,
      birthday.birthDate.day,
      0, 0, 0,
    );
  }

  // Calculate notification time by subtracting notifyBefore duration
  final scheduledDate = nextBirthday.subtract(birthday.notifyBefore);

  final tzScheduledDate = tz.TZDateTime.from(scheduledDate, tz.local);

  await flutterLocalNotificationsPlugin.zonedSchedule(
    birthday.hashCode, // unique notification ID for this birthday
    "🎉 Birthday Reminder",
    "Today is ${birthday.name}'s birthday!",
    tzScheduledDate,
    const NotificationDetails(
      android: AndroidNotificationDetails(
        'birthday_channel',
        'Birthday Notifications',
        channelDescription: 'Reminders for birthdays',
        importance: Importance.high,
        priority: Priority.high,
      ),
    ),
    androidAllowWhileIdle: true,
    uiLocalNotificationDateInterpretation:
    UILocalNotificationDateInterpretation.absoluteTime,
    matchDateTimeComponents: DateTimeComponents.dateAndTime, // exact date+time match
  );
}
