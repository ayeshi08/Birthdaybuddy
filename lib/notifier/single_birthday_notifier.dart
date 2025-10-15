import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../model/birthday.dart';
import '../utils/notificationScheduling_service.dart';

class BirthdayNotifier extends FamilyNotifier<Birthday?, int> {
  late final Box<Birthday> _box;
  late final int birthdayKey;

  @override
  Birthday? build(int key) {
    birthdayKey = key;
    _box = Hive.box<Birthday>('birthdays');
    return _box.get(birthdayKey);
  }

  Future<void> toggleNotifications() async {
    final current = state;
    if (current == null) return;

    final newStatus = !current.notificationsEnabled;
    var updated = current.copyWith(notificationsEnabled: newStatus);

    // Ensure notification ID exists
    if (updated.notificationId == 0) {
      final newId = DateTime.now().millisecondsSinceEpoch.remainder(100000);
      updated = updated.copyWith(notificationId: newId);
    }

    if (updated.notificationId == 0) {
      final newId = DateTime.now().millisecondsSinceEpoch.remainder(100000);
      updated = updated.copyWith(notificationId: newId);
    }

    await _box.put(birthdayKey, updated);

    if (newStatus) {
      await NotificationService.cancelReminder(updated);
      await NotificationService.scheduleReminder(updated);
    } else {
      await NotificationService.cancelReminder(updated);
    }


    state = updated;
  }

  Future<void> updateBirthday(Birthday updated) async {
    await _box.put(birthdayKey, updated);
    state = updated;
  }

  Future<void> deleteBirthday() async {
    final current = state;
    if (current != null) {
      await NotificationService.cancelReminder(current);
    }

    await _box.delete(birthdayKey);
    state = null;
  }

  Future<void> refresh() async {
    state = _box.get(birthdayKey);
  }

  Future<void> rescheduleReminders() async {
    final birthday = _box.get(birthdayKey);
    if (birthday != null && birthday.notificationsEnabled) {
      await NotificationService.cancelReminder(birthday);
      await NotificationService.scheduleReminder(birthday);
    }
  }
}
