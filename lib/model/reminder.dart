import 'package:hive/hive.dart';

part 'reminder.g.dart';

@HiveType(typeId: 1) // Make sure this typeId is unique
class Reminder extends HiveObject {
  @HiveField(0)
  final DateTime date;

  @HiveField(1)
  final int hour;

  @HiveField(2)
  final int minute;

  Reminder({
    required this.date,
    required this.hour,
    required this.minute,
  });
}
