import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/head_color.dart';
import '../model/birthday.dart';
import '../model/reminder.dart';
import '../utils/image_picker.dart';
import '../utils/notificationScheduling_service.dart';

class AddBirthdayDialog extends StatefulWidget {
  final Box<Birthday> birthdayBox;

  const AddBirthdayDialog({Key? key, required this.birthdayBox}) : super(key: key);

  static Future<void> showAddBirthdayDialog(BuildContext context, Box<Birthday> birthdayBox) {
    return showDialog(
      context: context,
      builder: (_) => AddBirthdayDialog(birthdayBox: birthdayBox),
    );
  }

  @override
  _AddBirthdayDialogState createState() => _AddBirthdayDialogState();
}

class _AddBirthdayDialogState extends State<AddBirthdayDialog> {
  final _formKey = GlobalKey<FormState>();
  String name = '';
  DateTime? birthDate;
  bool isYearKnown = false;
  String? imagePath;
  Set<NotifyOption> selectedNotifyOptions = {NotifyOption.oneHourBefore};
  List<Reminder> customReminders = [];

  @override
  void initState() {
    super.initState();
    imagePath = null;
  }

  Future<void> _selectImage() async {
    final picked = await pickAndSaveImage();
    if (picked != null) setState(() => imagePath = picked);
  }

  Future<void> _selectBirthDate() async {
    final now = DateTime.now();
    final selected = await showDatePicker(
      context: context,
      initialDate: birthDate ?? now,
      firstDate: DateTime(1900),
      lastDate: DateTime(now.year + 5),
      builder: (ctx, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: ColorScheme.light(
            primary: HeadColor.secondary,
            onPrimary: Colors.white,
            onSurface: Colors.black,
          ),
        ),
        child: child!,
      ),
    );
    if (selected != null) setState(() => birthDate = selected);
  }

  Future<void> _onAddPressed() async {
    if (!_formKey.currentState!.validate()) return;
    if (birthDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please select birth date", style: TextStyle(fontFamily: 'Poppins'))),
      );
      return;
    }

    final birthday = Birthday(
      name: name,
      birthDate: DateTime(birthDate!.year, birthDate!.month, birthDate!.day),
      birthYear: isYearKnown ? birthDate!.year : null,
      birthTime: DateTime(birthDate!.year, birthDate!.month, birthDate!.day, 0, 0),
      imagePath: imagePath,
      notifyOptionIndexes: selectedNotifyOptions.map((e) => e.index).toList(),
      customReminders: customReminders.isNotEmpty ? customReminders : null,
      notificationId: 0,
    );

    await widget.birthdayBox.add(birthday);
    await NotificationService.scheduleReminder(birthday);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: HeadColor.background(context),
      title: Text(
        'Add Birthday',
        style: TextStyle(
          fontFamily: 'Poppins',
          color: HeadColor.text(context),
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              GestureDetector(
                onTap: _selectImage,
                child: CircleAvatar(
                  radius: 40.r,
                  backgroundImage: imagePath != null ? FileImage(File(imagePath!)) : null,
                  backgroundColor: HeadColor.secondary,
                  child: imagePath == null
                      ? Icon(Icons.person, size: 40.sp, color: Colors.white)
                      : null,
                ),
              ),
              SizedBox(height: 16.h),

              // Name input
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Name',
                  labelStyle: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 16.sp,
                    color: HeadColor.text(context),
                  ),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r)),
                  contentPadding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
                ),
                style: TextStyle(
                  fontFamily: 'Poppins',
                  color: HeadColor.text(context),
                  fontSize: 16.sp,
                ),
                onChanged: (val) => name = val,
                validator: (val) => val == null || val.isEmpty ? 'Enter a name' : null,
              ),
              SizedBox(height: 16.h),

              // Birthdate
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: HeadColor.secondary,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 20.w),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                ),
                onPressed: _selectBirthDate,
                child: Text(
                  birthDate == null
                      ? 'Select Birth Date'
                      : isYearKnown
                      ? ' ${DateFormat('MMM d, y').format(birthDate!)}'
                      : '${DateFormat('MMM d').format(birthDate!)}',
                  style: TextStyle(fontFamily: 'Poppins', fontSize: 16.sp),
                ),
              ),
              SizedBox(height: 12.h),

              // Year known checkbox
              Row(
                children: [
                  Checkbox(
                    value: isYearKnown,
                    onChanged: (v) => setState(() => isYearKnown = v ?? false),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    'Year Known',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      color: HeadColor.text(context),
                      fontSize: 16.sp,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),

              // Notify me
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Notify Me:',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    color: HeadColor.text(context),
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              // Notification Options
              ...NotifyOption.values.where((o) => o != NotifyOption.multiple).map(
                    (option) => CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    option.name,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      color: HeadColor.text(context),
                      fontSize: 15.sp,
                    ),
                  ),
                  value: selectedNotifyOptions.contains(option),
                  onChanged: (v) {
                    setState(() {
                      if (v == true) {
                        selectedNotifyOptions.add(option);
                      } else {
                        selectedNotifyOptions.remove(option);
                      }
                    });
                  },
                  activeColor: HeadColor.secondary,
                  controlAffinity: ListTileControlAffinity.leading,
                  visualDensity: VisualDensity.compact,
                ),
              ),

              // Custom reminders
              if (selectedNotifyOptions.contains(NotifyOption.custom))
                Column(
                  children: [
                    ...customReminders.map(
                          (r) => ListTile(
                        contentPadding: EdgeInsets.symmetric(horizontal: 0.w),
                        title: Text(
                          '${DateFormat('MMM d').format(r.date)} at ${r.hour.toString().padLeft(2, '0')}:${r.minute.toString().padLeft(2, '0')}',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            color: HeadColor.text(context),
                            fontSize: 15.sp,
                          ),
                        ),
                        trailing: IconButton(
                          icon: Icon(Icons.delete, color: Colors.red, size: 24.sp),
                          onPressed: () => setState(() => customReminders.remove(r)),
                          splashRadius: 20.r,
                        ),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () async {
                        final pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(1900),
                          lastDate: DateTime(DateTime.now().year, 12, 31),
                        );
                        if (pickedDate != null) {
                          final pickedTime = await showTimePicker(
                            context: context,
                            initialTime: TimeOfDay.now(),
                          );
                          if (pickedTime != null) {
                            setState(() => customReminders.add(
                              Reminder(
                                date: pickedDate,
                                hour: pickedTime.hour,
                                minute: pickedTime.minute,
                              ),
                            ));
                          }
                        }
                      },
                      icon: Icon(Icons.add, color: HeadColor.secondary, size: 24.sp),
                      label: Text(
                        'Add Reminder',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          color: HeadColor.secondary,
                          fontSize: 16.sp,
                        ),
                      ),
                      style: TextButton.styleFrom(padding: EdgeInsets.symmetric(vertical: 8.h)),
                    ),
                  ],
                ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(
            'Cancel',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 16.sp,
              color: Colors.red.shade900,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: HeadColor.secondary,
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 24.w),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
          ),
          onPressed: _onAddPressed,
          child: Text(
            'Add',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 16.sp,
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
