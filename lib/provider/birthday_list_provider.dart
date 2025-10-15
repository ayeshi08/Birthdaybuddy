import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import '../model/birthday.dart';
import '../utils/notificationScheduling_service.dart';

final birthdayListProvider = StateNotifierProvider<BirthdayListNotifier, List<Birthday>>((ref) {
  return BirthdayListNotifier();
});

class BirthdayListNotifier extends StateNotifier<List<Birthday>> {
  BirthdayListNotifier() : super([]) {
    _loadBirthdays();
  }

  Future<void> _loadBirthdays() async {
    final box = Hive.box<Birthday>('birthdays');
    state = box.values.toList();

    // Listen for changes in the box
    box.watch().listen((event) {
      state = box.values.toList();
    });
  }

  // This is the method you add for deletion
  Future<void> deleteBirthdayByKey(dynamic key) async {
    final box = Hive.box<Birthday>('birthdays');
    await box.delete(key);
    state = box.values.toList();
  }


  Future<void> refresh() async {
    final box = Hive.box<Birthday>('birthdays');
    state = box.values.toList();
  }
}
