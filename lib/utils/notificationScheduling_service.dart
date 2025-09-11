import 'dart:io';  // <-- Make sure to import this at the top for File check
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import '../model/birthday.dart';
import '../model/reminder.dart';

class NotificationService {
  static void initializeService() {
    AwesomeNotifications().initialize(
      null,
      [
        NotificationChannel(
          channelKey: 'birthday_channel',
          channelName: 'Birthday Notifications',
          channelDescription: 'Birthday reminders',
          importance: NotificationImportance.High,
        ),
      ],
    );
  }

  static Future<void> scheduleReminder(Birthday birthday) async {
    final now = DateTime.now();
    final baseId = birthday.notificationId != 0 ? birthday.notificationId : birthday.hashCode;

    // Primary birthday time
    await _scheduleSingle(birthday.birthDate, baseId, birthday);

    // Notification options
    if (birthday.notifyOptionIndexes.contains(NotifyOption.oneHourBefore.index)) {
      await _scheduleSingle(birthday.birthDate.subtract(Duration(hours: 1)), baseId + 10, birthday);
    }
    if (birthday.notifyOptionIndexes.contains(NotifyOption.oneDayBefore.index)) {
      await _scheduleSingle(birthday.birthDate.subtract(Duration(days: 1)), baseId + 20, birthday);
    }
    if (birthday.customReminders != null) {
      for (int i = 0; i < birthday.customReminders!.length; i++) {
        final r = birthday.customReminders![i];
        final dt = DateTime(r.date.year, r.date.month, r.date.day, r.hour, r.minute);
        await _scheduleSingle(dt, baseId + 100 + i, birthday);
      }
    }
  }

  static Future<void> _scheduleSingle(DateTime dt, int id, Birthday birthday) async {
    DateTime now = DateTime.now();

    // Calculate how many days left to next birthday (month & day only)
    DateTime thisYearBirthday = DateTime(now.year, birthday.birthDate.month, birthday.birthDate.day);
    int daysLeft = thisYearBirthday.difference(DateTime(now.year, now.month, now.day)).inDays;

    if (daysLeft < 0) {
      // Birthday passed this year, get days until next year's birthday
      DateTime nextYearBirthday = DateTime(now.year + 1, birthday.birthDate.month, birthday.birthDate.day);
      daysLeft = nextYearBirthday.difference(DateTime(now.year, now.month, now.day)).inDays;
    }

    String message;
    if (daysLeft == 0) {
      message = "🎉 It's ${birthday.name}'s Birthday! Wish them a happy birthday today! 🎂";
    } else {
      message = "Hey, only $daysLeft day${daysLeft > 1 ? 's' : ''} left until ${birthday.name}'s birthday!";
    }

    final hasImage = birthday.imagePath != null && File(birthday.imagePath!).existsSync();

    DateTime scheduled = dt.isBefore(now)
        ? dt.add(Duration(days: 365))
        : dt;

    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: id,
        channelKey: 'birthday_channel',
        title: '🎂 Birthday Reminder',
        body: message,
        notificationLayout: hasImage ? NotificationLayout.BigPicture : NotificationLayout.Default,
        bigPicture: hasImage ? 'file://${birthday.imagePath}' : null,
        largeIcon: hasImage ? 'file://${birthday.imagePath}' : null,
        backgroundColor: Colors.purple.shade50,
        wakeUpScreen: true,
        category: NotificationCategory.Reminder,
      ),
      schedule: NotificationCalendar(
        year: scheduled.year,
        month: scheduled.month,
        day: scheduled.day,
        hour: scheduled.hour,
        minute: scheduled.minute,
        second: scheduled.second,
        millisecond: 0,
        repeats: true,
        allowWhileIdle: true,
        preciseAlarm: true,
      ),
    );
  }

  static Future<void> cancelReminder(Birthday birthday) async {
    final baseId = birthday.notificationId != 0 ? birthday.notificationId : birthday.hashCode;
    await AwesomeNotifications().cancel(baseId);
    await AwesomeNotifications().cancel(baseId + 10);
    await AwesomeNotifications().cancel(baseId + 20);
    if (birthday.customReminders != null) {
      for (int i = 0; i < birthday.customReminders!.length; i++) {
        await AwesomeNotifications().cancel(baseId + 100 + i);
      }
    }
  }
}
