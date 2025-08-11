import 'package:hive/hive.dart';

part 'birthday.g.dart';  // This will be generated

@HiveType(typeId: 0)
class Birthday extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  DateTime birthDate;

  @HiveField(2)
  DateTime reminderTime;

  @HiveField(3)
  Duration notifyBefore;

  Birthday({
    required this.name,
    required this.birthDate,
    required this.reminderTime,
    required this.notifyBefore,
  });
}
