import 'package:flutter/cupertino.dart';
import '../model/birthday.dart';
import '../model/reminder.dart';

class BirthdayFormProvider extends ChangeNotifier {
  String name = '';
  DateTime? birthDate;
  bool isYearKnown = false;
  String? imagePath;
  Set<NotifyOption> selectedNotifyOptions = {NotifyOption.oneHourBefore};
  List<Reminder> customReminders = [];

  void initializeFromBirthday(Birthday birthday) {
    name = birthday.name;
    birthDate = birthday.birthDate;
    isYearKnown = birthday.birthYear != null;
    imagePath = birthday.imagePath;
    selectedNotifyOptions = birthday.notifyOptionIndexes
        .map((index) => NotifyOption.values[index])
        .toSet();
    customReminders = birthday.customReminders ?? [];
    notifyListeners();
  }

  void setName(String val) {
    name = val;
    notifyListeners();
  }

  void setBirthDate(DateTime val) {
    birthDate = val;
    notifyListeners();
  }

  void toggleYearKnown(bool val) {
    isYearKnown = val;
    notifyListeners();
  }

  void setImagePath(String? path) {
    imagePath = path;
    notifyListeners();
  }

  void toggleNotifyOption(NotifyOption option, bool isSelected) {
    if (isSelected) {
      selectedNotifyOptions.add(option);
    } else {
      selectedNotifyOptions.remove(option);
    }
    notifyListeners();
  }

  void setNotifyOptions(Set<NotifyOption> options) {
    selectedNotifyOptions = options;
    notifyListeners();
  }

  void addCustomReminder(Reminder reminder) {
    customReminders.add(reminder);
    notifyListeners();
  }

  void removeCustomReminder(Reminder reminder) {
    customReminders.remove(reminder);
    notifyListeners();
  }

  void clearCustomReminders() {
    customReminders.clear();
    notifyListeners();
  }
}
