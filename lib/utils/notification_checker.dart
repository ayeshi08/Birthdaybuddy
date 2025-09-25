import 'package:shared_preferences/shared_preferences.dart';
import '../model/birthday.dart';
import 'birthday_notification.dart';
import 'package:hive/hive.dart';

Future<void> checkForNotifications(Box<Birthday> birthdayBox) async {
  final birthdays = birthdayBox.values.toList();
  final today = DateTime.now();

  final prefs = await SharedPreferences.getInstance();
  final lastOpen = prefs.getString('last_opened') ?? today.toIso8601String();
  final lastOpenedDate = DateTime.parse(lastOpen);
  final daysSinceLastOpen = today.difference(lastOpenedDate).inDays;

  for (var birthdayEntry in birthdays) {
    showBirthdayNotification(
      birthday: birthdayEntry,
      today: DateTime.now(),
      daysSinceLastOpen: 3,
      theme: NotificationTheme.fun, // 👈 or get this from user settings
    );


  }

  prefs.setString('last_opened', today.toIso8601String());
}
