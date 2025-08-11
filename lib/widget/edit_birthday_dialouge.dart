import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../model/birthday.dart';
import '../utils/notification_helper.dart';

Future<void> showEditBirthdayDialog(
    BuildContext context, Birthday birthday, int index) async {
  final birthdayBox = Hive.box<Birthday>('birthdays');
  final nameController = TextEditingController(text: birthday.name);
  DateTime selectedDate = birthday.birthDate;
  Duration notifyBefore = birthday.notifyBefore ?? Duration(hours: 1);
  Duration? customDuration = notifyBefore;

  String selectedNotifyOption = notifyBefore.inDays == 1
      ? '1 day before'
      : notifyBefore.inHours == 1
      ? '1 hour before'
      : 'Custom';

  final Map<String, Duration?> notifyOptions = {
    '1 hour before': Duration(hours: 1),
    '1 day before': Duration(days: 1),
    'Custom': null,
  };

  await showDialog(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setState) {
        return AlertDialog(
          title: const Text("Edit Birthday"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Name'),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () async {
                    final date = await showDatePicker(
                      context: context,
                      initialDate: selectedDate,
                      firstDate: DateTime(1900),
                      lastDate: DateTime(2100),
                    );
                    if (date != null) {
                      setState(() => selectedDate = date);
                    }
                  },
                  child: Text("Birth Date: ${selectedDate.toLocal()}".split(' ')[0]),
                ),
                const SizedBox(height: 10),
                DropdownButton<String>(
                  value: selectedNotifyOption,
                  items: notifyOptions.keys.map((option) {
                    return DropdownMenuItem<String>(
                      value: option,
                      child: Text(option),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedNotifyOption = value!;
                      if (value == 'Custom') {
                        notifyBefore = customDuration ?? Duration(hours: 1);
                      } else {
                        notifyBefore = notifyOptions[value]!;
                        customDuration = null;
                      }
                    });
                  },
                ),
                if (selectedNotifyOption == 'Custom')
                  ElevatedButton(
                    onPressed: () async {
                      final pickedTime = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay(
                          hour: notifyBefore.inHours % 24,
                          minute: notifyBefore.inMinutes.remainder(60),
                        ),
                      );
                      if (pickedTime != null) {
                        setState(() {
                          notifyBefore = Duration(
                            hours: pickedTime.hour,
                            minutes: pickedTime.minute,
                          );
                          customDuration = notifyBefore;
                        });
                      }
                    },
                    child: Text(
                      "Custom Time: ${notifyBefore.inHours}h ${notifyBefore.inMinutes.remainder(60)}m",
                    ),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                if (nameController.text.isNotEmpty && selectedDate != null) {
                  if (notifyBefore.inMinutes <= 0) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('Notification time must be > 0')),
                    );
                    return;
                  }

                  try {
                    print(
                        'Updating: ${nameController.text}, notifyBefore: ${notifyBefore.inMinutes} minutes');

                    final updatedBirthday = Birthday(
                      name: nameController.text,
                      birthDate: selectedDate,
                      reminderTime: selectedDate,
                      notifyBefore: notifyBefore,
                    );

                    await birthdayBox.putAt(index, updatedBirthday);

                    try {
                      await scheduleBirthdayNotification(updatedBirthday);
                    } catch (e) {
                      print('Notification error: $e');
                    }

                    Navigator.pop(context); // Close dialog
                  } catch (e, stack) {
                    print('Failed to update: $e');
                    print(stack);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Failed to update: $e')),
                    );
                  }
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please enter all details')),
                  );
                }
              },
              child: const Text("Update"),
            ),
          ],
        );
      },
    ),
  );
}
