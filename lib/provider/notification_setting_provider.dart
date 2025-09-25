// // // // providers/notification_settings_provider.dart
// // //
// // // import 'package:flutter/material.dart';
// // // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // // import 'package:hive/hive.dart';
// // //
// // // import '../model/birthday.dart';
// // //
// // // // State class
// // // class NotificationSettingsState {
// // //   final bool globalEnabled;
// // //   final TimeOfDay defaultTime;
// // //   final List<Birthday> birthdays;
// // //
// // //   NotificationSettingsState({
// // //     required this.globalEnabled,
// // //     required this.defaultTime,
// // //     required this.birthdays,
// // //   });
// // //
// // //   NotificationSettingsState copyWith({
// // //     bool? globalEnabled,
// // //     TimeOfDay? defaultTime,
// // //     List<Birthday>? birthdays,
// // //   }) {
// // //     return NotificationSettingsState(
// // //       globalEnabled: globalEnabled ?? this.globalEnabled,
// // //       defaultTime: defaultTime ?? this.defaultTime,
// // //       birthdays: birthdays ?? this.birthdays,
// // //     );
// // //   }
// // // }
// // //
// // // class NotificationSettingsNotifier extends StateNotifier<NotificationSettingsState> {
// // //   NotificationSettingsNotifier() : super(
// // //     NotificationSettingsState(
// // //       globalEnabled: true,
// // //       defaultTime: const TimeOfDay(hour: 0, minute: 0),
// // //       birthdays: [],
// // //     ),
// // //   ) {
// // //     _init();
// // //   }
// // //
// // //   Future<void> _init() async {
// // //     final box = Hive.box<Birthday>('birthdaysBox');
// // //     // Load global setting & defaultTime from storage if you have
// // //     // For now assume true & midnight
// // //
// // //     // Listen to changes in box
// // //     box.watch().listen((event) {
// // //       // whenever something in the birthdayBox changes, reload list
// // //       _loadBirthdays();
// // //     });
// // //
// // //     _loadBirthdays();
// // //   }
// // //
// // //   void _loadBirthdays() {
// // //     final box = Hive.box<Birthday>('birthdaysBox');
// // //     final list = box.values.toList();
// // //     state = state.copyWith(birthdays: list);
// // //   }
// // //
// // //   void toggleGlobal(bool enabled) {
// // //     state = state.copyWith(globalEnabled: enabled);
// // //     // Persist this value (e.g. Hive or SharedPreferences)
// // //   }
// // //
// // //   void setDefaultTime(TimeOfDay t) {
// // //     state = state.copyWith(defaultTime: t);
// // //     // Persist default time
// // //   }
// // //
// // //   Future<void> toggleBirthday(Birthday b, bool enabled) async {
// // //     // Suppose `enabled` means whether reminders are turned on for that birthday.
// // //     // You may need to modify `notifyOptionIndexes` or `customReminders` to reflect this
// // //     // Example: if enabled, ensure there is at least one reminder
// // //     // (maybe defaultTime or b.birthTime); if disabled, clear those reminders.
// // //
// // //     final box = Hive.box<Birthday>('birthdaysBox');
// // //     final key = b.key;
// // //
// // //     // Create modified Birthday
// // //     Birthday modified;
// // //     if (enabled) {
// // //       // if no notifyOptionIndexes, set some default, e.g. index 0 or using customReminders with defaultTime
// // //       if (b.notifyOptionIndexes.isEmpty && (b.customReminders == null || b.customReminders!.isEmpty)) {
// // //         // set a notifyOptionIndex, e.g., "oneDayBefore" or "custom"
// // //         modified = b.copyWith(
// // //           notifyOptionIndexes: [0], // choose your default index
// // //           // optionally customReminders as needed
// // //         );
// // //       } else {
// // //         modified = b; // already has reminder options
// // //       }
// // //     } else {
// // //       // disable — clear notifyOptionIndexes and customReminders maybe
// // //       modified = b.copyWith(
// // //         notifyOptionIndexes: [],
// // //         customReminders: [],
// // //       );
// // //     }
// // //
// // //     await box.put(key, modified);
// // //     // state will update automatically via box.watch
// // //   }
// // //
// // //   Future<void> updateBirthdayTime(Birthday b, TimeOfDay t) async {
// // //     final box = Hive.box<Birthday>('birthdaysBox');
// // //     final key = b.key;
// // //
// // //     // Update time. If using customReminders, possibly update that; here we update birthTime
// // //     final DateTime newBirthTime = DateTime(
// // //       b.birthDate.year,
// // //       b.birthDate.month,
// // //       b.birthDate.day,
// // //       t.hour,
// // //       t.minute,
// // //     );
// // //
// // //     final modified = b.copyWith(birthTime: newBirthTime);
// // //     await box.put(key, modified);
// // //   }
// // //
// // // }
// // //
// // // final notificationSettingsProvider = StateNotifierProvider<
// // //     NotificationSettingsNotifier, NotificationSettingsState>(
// // //       (ref) => NotificationSettingsNotifier(),
// // // );
// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import 'package:hive/hive.dart';
// // import '../model/birthday.dart';
// //
// // final birthdayBoxProvider = FutureProvider<Box<Birthday>>((ref) async {
// //   return await Hive.openBox<Birthday>('birthdays');
// // });
// //
// // final birthdayListProvider = StreamProvider<List<Birthday>>((ref) async* {
// //   final box = await ref.watch(birthdayBoxProvider.future);
// //   yield box.values.toList(); // initial list
// //   await for (final _ in box.watch()) {
// //     yield box.values.toList(); // update when box changes
// //   }
// // });
// //
// // lib/provider/notification_settings_provider.dart
//
// // lib/provider/notification_settings_provider.dart
//
// // lib/provider/notification_settings_provider.dart
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
//
// // Enum for Reminder Modes
// enum ReminderMode {
//   notificationOnly,
//   notificationPlusMessage,
//   email,
// }
//
// // Enum for Notification Themes
// enum NotificationTheme {
//   fun,
//   professional,
//   simple,
//   silent,
// }
//
// class NotificationSettingsState {
//   final bool globalEnabled;
//   final TimeOfDay? dndStart;
//   final TimeOfDay? dndEnd;
//   final ReminderMode reminderMode;
//   final NotificationTheme notificationTheme;
//
//   NotificationSettingsState({
//     required this.globalEnabled,
//     required this.dndStart,
//     required this.dndEnd,
//     required this.reminderMode,
//     required this.notificationTheme,
//   });
//
//   NotificationSettingsState copyWith({
//     bool? globalEnabled,
//     TimeOfDay? dndStart,
//     TimeOfDay? dndEnd,
//     ReminderMode? reminderMode,
//     NotificationTheme? notificationTheme,
//   }) {
//     return NotificationSettingsState(
//       globalEnabled: globalEnabled ?? this.globalEnabled,
//       dndStart: dndStart ?? this.dndStart,
//       dndEnd: dndEnd ?? this.dndEnd,
//       reminderMode: reminderMode ?? this.reminderMode,
//       notificationTheme: notificationTheme ?? this.notificationTheme,
//     );
//   }
//
//   factory NotificationSettingsState.initial() {
//     return NotificationSettingsState(
//       globalEnabled: true,
//       dndStart: const TimeOfDay(hour: 22, minute: 0),
//       dndEnd: const TimeOfDay(hour: 7, minute: 0),
//       reminderMode: ReminderMode.notificationOnly,
//       notificationTheme: NotificationTheme.fun,
//     );
//   }
// }
//
// class NotificationSettingsNotifier extends StateNotifier<NotificationSettingsState> {
//   NotificationSettingsNotifier() : super(NotificationSettingsState.initial());
//
//   void toggleGlobal(bool enabled) {
//     state = state.copyWith(globalEnabled: enabled);
//   }
//
//   void setDndStart(TimeOfDay time) {
//     state = state.copyWith(dndStart: time);
//   }
//
//   void setDndEnd(TimeOfDay time) {
//     state = state.copyWith(dndEnd: time);
//   }
//
//   void setReminderMode(ReminderMode mode) {
//     state = state.copyWith(reminderMode: mode);
//   }
//
//   void setNotificationTheme(NotificationTheme theme) {
//     state = state.copyWith(notificationTheme: theme);
//   }
// }
//
// final notificationSettingsProvider = StateNotifierProvider<
//     NotificationSettingsNotifier, NotificationSettingsState>(
//       (ref) => NotificationSettingsNotifier(),
// );
