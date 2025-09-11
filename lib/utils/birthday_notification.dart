import 'dart:io';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import '../model/birthday.dart';

void showBirthdayNotification({
  required Birthday birthday,
  required DateTime today,
  required int daysSinceLastOpen,
}) {
  int daysLeft = birthday.birthDate.difference(today).inDays;

  String title = '';
  String body = '';

  if (daysLeft == 0) {
    title = '🎉 It\'s ${birthday.name}\'s Birthday!';
    body = 'Wish ${birthday.name} a happy birthday today! 🎂';
  } else if (daysLeft > 0 && daysLeft <= 7) {
    title = '⏰ ${birthday.name}\'s Birthday is Coming!';
    body = 'Only $daysLeft day${daysLeft > 1 ? 's' : ''} left until ${birthday.name}\'s birthday! 🎉';
  } else if (daysSinceLastOpen > 5) {
    title = '👀 We Missed You!';
    body = 'Check upcoming birthdays like ${birthday.name}\'s! 🎈';
  } else {
    return; // No notification needed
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
      color: Colors.deepOrange,   // try this as well
      backgroundColor: Colors.deepOrange,
      //defaultColor: Colors.red.shade900,
     // backgroundColor: Colors.red,
      wakeUpScreen: true,
      category: NotificationCategory.Reminder,
    ),
  );
}

int createUniqueId() {
  return DateTime.now().millisecondsSinceEpoch.remainder(100000);
}
