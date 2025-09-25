// import 'package:awesome_notifications/awesome_notifications.dart';
//
// class NotificationService {
//   static Future<void> initialize() async {
//     await AwesomeNotifications().initialize(
//       null,
//       [
//         NotificationChannel(
//           channelKey: 'birthday_channel',
//           channelName: 'Birthday Notifications',
//           channelDescription: 'Notifications for birthdays',
//           defaultColor: const Color(0xFF9D50DD),
//           ledColor: const Color(0xFF9D50DD),
//           importance: NotificationImportance.High,
//         )
//       ],
//       debug: true,
//     );
//   }
//
//   static Future<void> showSampleNotification() async {
//     await AwesomeNotifications().createNotification(
//       content: NotificationContent(
//         id: 999,
//         channelKey: 'birthday_channel',
//         title: '🎂 John Doe\'s Birthday!',
//         body: 'Wish them a happy birthday today!',
//         notificationLayout: NotificationLayout.Default,
//       ),
//     );
//   }
//
//   static Future<void> scheduleBirthdayNotification({
//     required int id,
//     required String name,
//     required DateTime dateTime,
//   }) async {
//     await AwesomeNotifications().createNotification(
//       content: NotificationContent(
//         id: id,
//         channelKey: 'birthday_channel',
//         title: '🎂 $name\'s Birthday!',
//         body: 'Don’t forget to wish them!',
//       ),
//       schedule: NotificationCalendar(
//         year: dateTime.year,
//         month: dateTime.month,
//         day: dateTime.day,
//         hour: dateTime.hour,
//         minute: dateTime.minute,
//         second: 0,
//         millisecond: 0,
//         repeats: true,
//       ),
//     );
//   }
// }
