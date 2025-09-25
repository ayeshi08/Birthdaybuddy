// import 'dart:io';
// import 'package:awesome_notifications/awesome_notifications.dart';
// import 'package:flutter/material.dart';
// import '../model/birthday.dart';
//
// void showBirthdayNotification({
//   required Birthday birthday,
//   required DateTime today,
//   required int daysSinceLastOpen,
// }) {
//   int daysLeft = birthday.birthDate.difference(today).inDays;
//
//   String title = '';
//   String body = '';
//
//   if (daysLeft == 0) {
//     title = '🎉 It\'s ${birthday.name}\'s Birthday!';
//     body = 'Wish ${birthday.name} a happy birthday today! 🎂';
//   } else if (daysLeft > 0 && daysLeft <= 7) {
//     title = '⏰ ${birthday.name}\'s Birthday is Coming!';
//     body = 'Only $daysLeft day${daysLeft > 1 ? 's' : ''} left until ${birthday.name}\'s birthday! 🎉';
//   } else if (daysSinceLastOpen > 5) {
//     title = '👀 We Missed You!';
//     body = 'Check upcoming birthdays like ${birthday.name}\'s! 🎈';
//   } else {
//     return; // No notification needed
//   }
//
//   final hasImage = birthday.imagePath != null && File(birthday.imagePath!).existsSync();
//
//   AwesomeNotifications().createNotification(
//     content: NotificationContent(
//
//       id: createUniqueId(),
//       channelKey: 'birthday_channel',
//       title: title,
//       body: body,
//       notificationLayout: hasImage ? NotificationLayout.BigPicture : NotificationLayout.Default,
//       bigPicture: hasImage ? 'file://${birthday.imagePath}' : null,
//       largeIcon: hasImage ? 'file://${birthday.imagePath}' : null,
//       color: Colors.deepOrange,   // try this as well
//       backgroundColor: Colors.deepOrange,
//       //defaultColor: Colors.red.shade900,
//      // backgroundColor: Colors.red,
//       wakeUpScreen: true,
//       category: NotificationCategory.Reminder,
//     ),
//   );
// }
//
// int createUniqueId() {
//   return DateTime.now().millisecondsSinceEpoch.remainder(100000);
// }
// import 'dart:io';
// import 'package:awesome_notifications/awesome_notifications.dart';
// import 'package:flutter/material.dart';
// import '../model/birthday.dart';
//
// void showBirthdayNotification({
//   required Birthday birthday,
//   required DateTime today,
//   required int daysSinceLastOpen,
// }) {
//   int daysLeft = birthday.birthDate.difference(today).inDays;
//
//   String title = '';
//   String body = '';
//
//   if (daysLeft == 0) {
//     title = '🎉 It\'s ${birthday.name}\'s Birthday!';
//     body = 'Wish ${birthday.name} a happy birthday today! 🎂';
//   } else if (daysLeft > 0 && daysLeft <= 7) {
//     title = '⏰ ${birthday.name}\'s Birthday is Coming!';
//     body = 'Only $daysLeft day${daysLeft > 1 ? 's' : ''} left until ${birthday.name}\'s birthday! 🎉';
//   } else if (daysSinceLastOpen > 5) {
//     title = '👀 We Missed You!';
//     body = 'Check upcoming birthdays like ${birthday.name}\'s! 🎈';
//   } else {
//     return; // No notification needed
//   }
//
//   final hasImage = birthday.imagePath != null && File(birthday.imagePath!).existsSync();
//
//   AwesomeNotifications().createNotification(
//     content: NotificationContent(
//
//       id: createUniqueId(),
//       channelKey: 'birthday_channel',
//       title: title,
//       body: body,
//       notificationLayout: hasImage ? NotificationLayout.BigPicture : NotificationLayout.Default,
//       bigPicture: hasImage ? 'file://${birthday.imagePath}' : null,
//       largeIcon: hasImage ? 'file://${birthday.imagePath}' : null,
//       color: Colors.deepOrange,   // try this as well
//       backgroundColor: Colors.deepOrange,
//       //defaultColor: Colors.red.shade900,
//      // backgroundColor: Colors.red,
//       wakeUpScreen: true,
//       category: NotificationCategory.Reminder,
//     ),
//   );
// }
//
// int createUniqueId() {
//   return DateTime.now().millisecondsSinceEpoch.remainder(100000);
// }
import 'dart:io';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import '../model/birthday.dart';

enum NotificationTheme {
  fun,
  professional,
  simple,
  silent,
}

void showBirthdayNotification({
  required Birthday birthday,
  required DateTime today,
  required int daysSinceLastOpen,
  required NotificationTheme theme, // <- New parameter
}) {
  int daysLeft = birthday.birthDate.difference(today).inDays;

  String title = '';
  String body = '';
  bool isToday = daysLeft == 0;

  // === Themed content builder ===
  switch (theme) {
    case NotificationTheme.fun:
      if (isToday) {
        title = '🎉 It\'s ${birthday.name}\'s Birthday! 🎂';
        body = 'Party time! Wish ${birthday.name} the happiest birthday ever! 🎈🎊';
      } else if (daysLeft > 0 && daysLeft <= 7) {
        title = '🎁 ${birthday.name}\'s Birthday is Coming!';
        body = 'Only $daysLeft day${daysLeft > 1 ? 's' : ''} left until the party! 🥳';
      } else if (daysSinceLastOpen > 5) {
        title = '👀 We Missed You!';
        body = 'Don’t miss fun birthdays like ${birthday.name}’s! 🎂🎉';
      } else {
        return;
      }
      break;

    case NotificationTheme.professional:
      if (isToday) {
        title = '${birthday.name}’s Birthday Today';
        body = 'Today is ${birthday.name}’s birthday. Consider sending your regards.';
      } else if (daysLeft > 0 && daysLeft <= 7) {
        title = 'Upcoming Birthday: ${birthday.name}';
        body = '${birthday.name}’s birthday is in $daysLeft day${daysLeft > 1 ? 's' : ''}.';
      } else if (daysSinceLastOpen > 5) {
        title = 'You’ve Been Away';
        body = 'Don’t forget upcoming birthdays like ${birthday.name}’s.';
      } else {
        return;
      }
      break;

    case NotificationTheme.simple:
      if (isToday) {
        title = 'Birthday: ${birthday.name}';
        body = 'It’s their special day.';
      } else if (daysLeft > 0 && daysLeft <= 7) {
        title = '${birthday.name}’s Birthday Soon';
        body = '$daysLeft day${daysLeft > 1 ? 's' : ''} to go.';
      } else if (daysSinceLastOpen > 5) {
        title = 'Welcome Back';
        body = 'Don’t forget about ${birthday.name}’s birthday.';
      } else {
        return;
      }
      break;

    case NotificationTheme.silent:
      if (isToday) {
        title = '${birthday.name} - Birthday Today';
        body = 'Celebrate quietly.';
      } else if (daysLeft > 0 && daysLeft <= 7) {
        title = '${birthday.name} - Birthday Approaching';
        body = '$daysLeft days left.';
      } else if (daysSinceLastOpen > 5) {
        title = 'Check Birthdays';
        body = '${birthday.name} has a birthday soon.';
      } else {
        return;
      }
      break;
  }

  final hasImage = birthday.imagePath != null && File(birthday.imagePath!).existsSync();

  AwesomeNotifications().createNotification(
    content: NotificationContent(
      id: createUniqueId(),
      channelKey: 'birthday_channel',
      title: title,
      body: body,
      notificationLayout: hasImage ? NotificationLayout.BigPicture : NotificationLayout.Default,
      bigPicture: hasImage ? 'file://${birthday.imagePath}' : null,
      largeIcon: hasImage ? 'file://${birthday.imagePath}' : null,
      color: theme == NotificationTheme.fun ? Colors.pinkAccent : Colors.deepOrange,
      backgroundColor: theme == NotificationTheme.simple ? Colors.grey.shade200 : Colors.deepOrange,
      wakeUpScreen: true,

      category: NotificationCategory.Reminder,
      locked: false,
      displayOnForeground: true,
      displayOnBackground: true,
      autoDismissible: true,
     // notificationSound: theme == NotificationTheme.silent ? null : 'resource://raw/notification', // Use custom sound or default
    ),
  );
}

int createUniqueId() {
  return DateTime.now().millisecondsSinceEpoch.remainder(100000);
}
