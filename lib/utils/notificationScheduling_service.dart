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
    if (!birthday.notificationsEnabled) {
      print("🔕 Notifications are disabled for ${birthday.name}, skipping scheduling.");
      return;
    }

    final now = DateTime.now();
    final baseId = birthday.notificationId != 0 ? birthday.notificationId : birthday.hashCode;

    final bdDateTime = DateTime(
      birthday.birthDate.year,
      birthday.birthDate.month,
      birthday.birthDate.day,
      birthday.birthTime.hour,
      birthday.birthTime.minute,
    );

// Primary birthday time
    await _scheduleSingle(bdDateTime, baseId, birthday);

// Notification options
    if (birthday.notifyOptionIndexes.contains(NotifyOption.oneHourBefore.index)) {
      await _scheduleSingle(bdDateTime.subtract(Duration(hours: 1)), baseId + 10, birthday);
    }
    if (birthday.notifyOptionIndexes.contains(NotifyOption.oneDayBefore.index)) {
      await _scheduleSingle(bdDateTime.subtract(Duration(days: 1)), baseId + 20, birthday);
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
    final Set<int> baseIds = {
      birthday.hashCode,
      if (birthday.notificationId != 0) birthday.notificationId,
    };

    for (final baseId in baseIds) {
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

}
// lib/utils/notification_service.dart

// assuming you have the enum defined somewhere
// import 'dart:io';
//
// import 'package:awesome_notifications/awesome_notifications.dart';
// import 'package:flutter/material.dart';
//
// import '../model/birthday.dart';
//
// enum NotificationTheme {
//   fun,
//   professional,
//   simple,
//   silent,
// }
//
// class NotificationService {
//   static void initializeService() {
//     AwesomeNotifications().initialize(
//       null,
//       [
//         NotificationChannel(
//           channelKey: 'birthday_channel_loud', // for normal/fun/etc.
//           channelName: 'Birthday Notifications (Loud)',
//           channelDescription: 'Birthday reminders with sound/vibration',
//           importance: NotificationImportance.High,
//           playSound: true,
//           enableVibration: true,
//         ),
//         NotificationChannel(
//           channelKey: 'birthday_channel_silent',
//           channelName: 'Birthday Notifications (Silent)',
//           channelDescription: 'Birthday reminders without sound/vibration',
//           importance: NotificationImportance.Low,
//           playSound: false,
//           enableVibration: false,
//         ),
//       ],
//     );
//   }
//
//   static Future<void> scheduleReminder(Birthday birthday, NotificationTheme theme) async {
//     // cancel old ones first
//     await cancelReminder(birthday);
//
//     if (!birthday.notificationsEnabled) {
//       return;
//     }
//
//     final baseId = birthday.notificationId != 0 ? birthday.notificationId : birthday.hashCode;
//
//     DateTime bdDateTime = DateTime(
//       birthday.birthDate.year,
//       birthday.birthDate.month,
//       birthday.birthDate.day,
//       birthday.birthTime.hour,
//       birthday.birthTime.minute,
//     );
//
//     // choose the channelKey based on the theme
//     String channelKey = (theme == NotificationTheme.silent) ? 'birthday_channel_silent' : 'birthday_channel_loud';
//
//     // schedule the primary notification
//     await _scheduleSingle(bdDateTime, baseId, birthday, theme, channelKey);
//
//     // other reminders (1 hour before, etc.)
//     if (birthday.notifyOptionIndexes.contains(NotifyOption.oneHourBefore.index)) {
//       await _scheduleSingle(bdDateTime.subtract(Duration(hours:1)), baseId + 10, birthday, theme, channelKey);
//     }
//     if (birthday.notifyOptionIndexes.contains(NotifyOption.oneDayBefore.index)) {
//       await _scheduleSingle(bdDateTime.subtract(Duration(days:1)), baseId + 20, birthday, theme, channelKey);
//     }
//     if (birthday.customReminders != null) {
//       for (int i = 0; i < birthday.customReminders!.length; i++) {
//         final r = birthday.customReminders![i];
//         DateTime dt = DateTime(r.date.year, r.date.month, r.date.day, r.hour, r.minute);
//         await _scheduleSingle(dt, baseId + 100 + i, birthday, theme, channelKey);
//       }
//     }
//   }
//
//   static Future<void> _scheduleSingle(
//       DateTime dt,
//       int id,
//       Birthday birthday,
//       NotificationTheme theme,
//       String channelKey,
//       ) async {
//     DateTime now = DateTime.now();
//     DateTime scheduled = dt;
//     if (dt.isBefore(now)) {
//       scheduled = DateTime(now.year + 1, dt.month, dt.day, dt.hour, dt.minute);
//     }
//
//     final hasImage = birthday.imagePath != null && File(birthday.imagePath!).existsSync();
//
//     // Build title/body/colors based on theme
//     String title;
//     String body;
//     Color bgColor;
//     switch (theme) {
//       case NotificationTheme.fun:
//         title = "🎉 It's ${birthday.name}'s Birthday!";
//         body = "Party time! Wish ${birthday.name} the happiest birthday ever! 🎈";
//         bgColor = Colors.pink.shade200;
//         break;
//       case NotificationTheme.professional:
//         title = "${birthday.name}'s Birthday Today";
//         body = "Today is ${birthday.name}'s birthday. Consider sending your regards.";
//         bgColor = Colors.blueGrey.shade100;
//         break;
//       case NotificationTheme.simple:
//         title = "Birthday: ${birthday.name}";
//         body = "It’s their special day.";
//         bgColor = Colors.white;
//         break;
//       case NotificationTheme.silent:
//         title = "${birthday.name} - Birthday Reminder";
//         body = "Reminder quietly at scheduled time.";
//         bgColor = Colors.grey.shade300;
//         break;
//     }
//
//     await AwesomeNotifications().createNotification(
//       content: NotificationContent(
//         id: id,
//         channelKey: channelKey,
//         title: title,
//         body: body,
//         notificationLayout: hasImage ? NotificationLayout.BigPicture : NotificationLayout.Default,
//         bigPicture: hasImage ? 'file://${birthday.imagePath}' : null,
//         largeIcon: hasImage ? 'file://${birthday.imagePath}' : null,
//         backgroundColor: bgColor,
//         wakeUpScreen: theme != NotificationTheme.silent,
//         category: NotificationCategory.Reminder,
//         displayOnForeground: true,
//         displayOnBackground: true,
//         autoDismissible: true,
//         locked: false,
//       ),
//       schedule: NotificationCalendar(
//         year: scheduled.year,
//         month: scheduled.month,
//         day: scheduled.day,
//         hour: scheduled.hour,
//         minute: scheduled.minute,
//         second: scheduled.second,
//         millisecond: 0,
//         repeats: true,
//         allowWhileIdle: true,
//         preciseAlarm: true,
//       ),
//     );
//   }
//
//   static Future<void> cancelReminder(Birthday birthday) async {
//     final baseId = birthday.notificationId != 0 ? birthday.notificationId : birthday.hashCode;
//     await AwesomeNotifications().cancel(baseId);
//     await AwesomeNotifications().cancel(baseId + 10);
//     await AwesomeNotifications().cancel(baseId + 20);
//     if (birthday.customReminders != null) {
//       for (int i = 0; i < birthday.customReminders!.length; i++) {
//         await AwesomeNotifications().cancel(baseId + 100 + i);
//       }
//     }
//   }
// }
//
