import 'package:birthbuddy/model/reminder.dart';
import 'package:hive/hive.dart';

part 'birthday.g.dart';

@HiveType(typeId: 0)
class Birthday extends HiveObject {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final DateTime birthDate;

  @HiveField(2)
  final DateTime birthTime;

  @HiveField(3)
  final String? imagePath;

  @HiveField(4)
  final int? birthYear;

  @HiveField(5)
  final List<int> notifyOptionIndexes;

  @HiveField(6)
  final List<Reminder>? customReminders;

  @HiveField(7)
  final int notificationId; // ✅ REQUIRED

  Birthday({
    required this.name,
    required this.birthDate,
    required this.birthTime,
    this.imagePath,
    this.birthYear,
    required this.notifyOptionIndexes,
    this.customReminders,
    required this.notificationId, // ✅ ADD THIS WHEN CREATING
  });

  Birthday copyWith({
    String? name,
    DateTime? birthDate,
    DateTime? birthTime,
    String? imagePath,
    int? birthYear,
    List<int>? notifyOptionIndexes,
    List<Reminder>? customReminders,
    int? notificationId,
  }) {
    return Birthday(
      name: name ?? this.name,
      birthDate: birthDate ?? this.birthDate,
      birthTime: birthTime ?? this.birthTime,
      imagePath: imagePath ?? this.imagePath,
      birthYear: birthYear ?? this.birthYear,
      notifyOptionIndexes: notifyOptionIndexes ?? this.notifyOptionIndexes,
      customReminders: customReminders ?? this.customReminders,
      notificationId: notificationId ?? this.notificationId,
    );
  }

// Add getters and scheduling logic here as before...
}

enum NotifyOption { oneHourBefore, oneDayBefore, custom, multiple }
