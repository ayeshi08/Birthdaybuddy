import 'package:hive/hive.dart'; // ✅ Import this before any annotation
import 'reminder.dart'; // or 'package:birthbuddy/model/reminder.dart' if needed

part 'birthday.g.dart'; // ✅ This must be here for Hive to generate the adapter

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
  final int notificationId;

  @HiveField(8) // ✅ NEW: Add this field if you want to track notification toggling
  final bool notificationsEnabled;

  Birthday({
    required this.name,
    required this.birthDate,
    required this.birthTime,
    this.imagePath,
    this.birthYear,
    required this.notifyOptionIndexes,
    this.customReminders,
    required this.notificationId,
    this.notificationsEnabled = true,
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
    bool? notificationsEnabled,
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
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }
}
enum NotifyOption {
  oneHourBefore,
  oneDayBefore,
  custom,
  multiple,
}
