import 'package:birthbuddy/model/birthday.dart';
import 'package:intl/intl.dart';

enum BirthdayFilterOption {
  all,
  today,
  thisMonth,
  customMonth,
}

List<Birthday> filterBirthdays({
  required Iterable<Birthday> allBirthdays,
  required BirthdayFilterOption selectedFilter,
  int? selectedCustomMonth,
}) {
  final now = DateTime.now();

  switch (selectedFilter) {
    case BirthdayFilterOption.today:
      final today = DateFormat('MM-dd').format(now);
      return allBirthdays.where((b) {
        final bday = DateFormat('MM-dd').format(b.birthDate);
        return bday == today;
      }).toList();

    case BirthdayFilterOption.thisMonth:
      final currentMonth = now.month;
      return allBirthdays.where((b) => b.birthDate.month == currentMonth).toList();

    case BirthdayFilterOption.customMonth:
      if (selectedCustomMonth == null) return [];
      return allBirthdays.where((b) => b.birthDate.month == selectedCustomMonth).toList();

    case BirthdayFilterOption.all:
    default:
      return allBirthdays.toList();
  }
}
