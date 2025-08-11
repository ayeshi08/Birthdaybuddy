import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../model/birthday.dart';
import '../utils/notification_helper.dart';

Future<void> showAddBirthdayDialog(BuildContext context) async {
  final birthdayBox = Hive.box<Birthday>('birthdays');
  final nameController = TextEditingController();
  DateTime? selectedDate;

  // Add a variable to hold user selection for notifyBefore
  Duration? notifyBefore = Duration(hours: 1); // default
  Duration customDuration = Duration(hours: 1); // for custom selection

  final Map<String, Duration?> notifyOptions = {
    '1 hour before': Duration(hours: 1),
    '1 day before': Duration(days: 1),
    'Custom': null,
  };
  String selectedNotifyOption = '1 hour before';

  await showDialog(
    context: context,
    builder: (context) {
      return StatefulBuilder(  // Use StatefulBuilder to update dropdown state inside dialog
        builder: (context, setState) {
          return AlertDialog(
            title: const Text("Add Birthday"),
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
                        initialDate: DateTime.now(),
                        firstDate: DateTime(1900),
                        lastDate: DateTime(2100),
                      );
                      if (date != null) {
                        selectedDate = date;
                        setState(() {});  // Update UI if you want to show selected date
                      }
                    },
                    child: Text(selectedDate == null
                        ? "Select Birth Date"
                        : "Birth Date: ${selectedDate!.toLocal()}".split(' ')[0]),
                  ),
                  const SizedBox(height: 10),

                  // Dropdown for notification timing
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
                          notifyBefore = customDuration;
                        } else {
                          notifyBefore = notifyOptions[value];
                        }
                      });
                    },
                  ),

                  // Optional: Add UI for custom input if notifyBefore is null (custom)
                  if (selectedNotifyOption == 'Custom')
                    Column(
                      children: [
                        const SizedBox(height: 10),
                        const Text("Notify me before:", style: TextStyle(fontWeight: FontWeight.bold)),
                        SizedBox(
                          height: 150,
                          child: CupertinoTimerPicker(
                            mode: CupertinoTimerPickerMode.hm, // use hms for seconds too
                            initialTimerDuration: const Duration(hours: 1),
                            onTimerDurationChanged: (Duration newDuration) {
                              setState(() {
                                notifyBefore = newDuration; // ✅ this line is key
                              });
                            },
                          ),
                        ),
                      ],
                    ),

                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text("Cancel"),
              ),
              ElevatedButton(
                onPressed: () async {
                  if (nameController.text.isNotEmpty &&
                      selectedDate != null &&
                      notifyBefore != null) {
                    final birthday = Birthday(
                      name: nameController.text,
                      birthDate: selectedDate!,
                      reminderTime: selectedDate!, // We'll use this as base
                      notifyBefore: notifyBefore!,
                    );

                    try {
                      await birthdayBox.add(birthday);
                      await scheduleBirthdayNotification(birthday);
                    } catch (e) {
                      print("Error adding birthday or scheduling notification: $e");
                    }

                    Navigator.of(context).pop(); // Close dialog
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please enter all details')),
                    );
                  }
                },
                child: const Text("Add"),
              ),
            ],
          );
        },
      );
    },
  );
}
