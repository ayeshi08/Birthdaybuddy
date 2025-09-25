// // lib/screen/notification_settings_screen.dart
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
//
// import '../provider/notification_setting_provider.dart';
//
// class NotificationSettingsScreen extends ConsumerWidget {
//   const NotificationSettingsScreen({Key? key}) : super(key: key);
//
//   Future<TimeOfDay?> _pickTime(BuildContext context, TimeOfDay initial) async {
//     return await showTimePicker(
//       context: context,
//       initialTime: initial,
//     );
//   }
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final settings = ref.watch(notificationSettingsProvider);
//     final notifier = ref.read(notificationSettingsProvider.notifier);
//
//     return Scaffold(
//       appBar: AppBar(title: const Text('Notification Settings')),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: ListView(
//           children: [
//             // Global Enable/Disable
//             SwitchListTile(
//               title: const Text('Enable Birthday Notifications'),
//               value: settings.globalEnabled,
//               onChanged: notifier.toggleGlobal,
//             ),
//
//             const Divider(),
//
//             // Do Not Disturb
//             ListTile(
//               title: const Text('Do Not Disturb (Birthday Silence Mode)'),
//               subtitle: Text(
//                 'From ${settings.dndStart?.format(context) ?? '??:??'} to ${settings.dndEnd?.format(context) ?? '??:??'}',
//               ),
//               trailing: IconButton(
//                 icon: const Icon(Icons.edit),
//                 onPressed: () async {
//                   // When calling _pickTime:
//                   final pickedStart = await _pickTime(context, settings.dndStart ?? TimeOfDay(hour: 22, minute: 0));
//                   final pickedEnd = await _pickTime(context, settings.dndEnd ?? TimeOfDay(hour: 7, minute: 0));
//                 },
//               ),
//             ),
//
//             const Divider(),
//
//             // Reminder Mode
//             const Text('Reminder Mode', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//             RadioListTile<ReminderMode>(
//               title: const Text('Notification Only 🛎'),
//               value: ReminderMode.notificationOnly,
//               groupValue: settings.reminderMode,
//               onChanged: (ReminderMode? value) {
//                 if (value != null) {
//                   notifier.setReminderMode(value);
//                 }
//               },
//
//             ),
//             RadioListTile<ReminderMode>(
//               title: const Text('Notification + Message 💬'),
//               value: ReminderMode.notificationPlusMessage,
//               groupValue: settings.reminderMode,
//               onChanged: (ReminderMode? value) {
//                 if (value != null) {
//                   notifier.setReminderMode(value);
//                 }
//               },
//
//
//             ),
//             RadioListTile<ReminderMode>(
//               title: const Text('Email 📧'),
//               value: ReminderMode.email,
//               groupValue: settings.reminderMode,
//               onChanged: (ReminderMode? value) {
//                 if (value != null) {
//                   notifier.setReminderMode(value);
//                 }
//               },
//
//             ),
//
//             const Divider(),
//
//             // Notification Theme
//             const Text('Notification Theme', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//             RadioListTile<NotificationTheme>(
//               title: const Text('Fun 🎈'),
//               value: NotificationTheme.fun,
//               groupValue: settings.notificationTheme,
//
//               onChanged: (NotificationTheme? value) {
//                 if (value != null) {
//                   notifier.setNotificationTheme(value);
//                 }
//               },
//             ),
//             RadioListTile<NotificationTheme>(
//               title: const Text('Professional 💼'),
//               value: NotificationTheme.professional,
//               groupValue: settings.notificationTheme,
//               onChanged: (NotificationTheme? value) {
//                 if (value != null) {
//                   notifier.setNotificationTheme(value);
//                 }
//               },
//             ),
//             RadioListTile<NotificationTheme>(
//               title: const Text('Simple 🎂'),
//               value: NotificationTheme.simple,
//               groupValue: settings.notificationTheme,
//               onChanged: (NotificationTheme? value) {
//                 if (value != null) {
//                   notifier.setNotificationTheme(value);
//                 }
//               },
//             ),
//             RadioListTile<NotificationTheme>(
//               title: const Text('Silent 🔕'),
//               value: NotificationTheme.silent,
//               groupValue: settings.notificationTheme,
//               onChanged: (NotificationTheme? value) {
//                 if (value != null) {
//                   notifier.setNotificationTheme(value);
//                 }
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
