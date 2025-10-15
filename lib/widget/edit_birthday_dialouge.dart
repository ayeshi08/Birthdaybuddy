import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Theme/head_color.dart';
import '../model/birthday.dart';
import '../model/reminder.dart';
import '../provider/birthday_form_provider.dart';
import '../utils/image_picker.dart';
import '../utils/notificationScheduling_service.dart';

Future<bool?> showEditBirthdayDialog(
    BuildContext context,
    Box<Birthday> birthdayBox,
    int birthdayKey,
    Birthday originalBirthday,
    ) {
  final form = BirthdayFormProvider();
  form.initializeFromBirthday(originalBirthday);

  final _formKey = GlobalKey<FormState>();

  return showDialog<bool>(
    context: context,
    builder: (ctx) {
      return ChangeNotifierProvider.value(
        value: form,
        child: Consumer<BirthdayFormProvider>(
          builder: (context, form, _) {
            return AlertDialog(
              title: Text(
                'Edit Birthday',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.bold,
                  color: HeadColor.text(context),
                  fontSize: 20.sp,
                ),
              ),
              backgroundColor: HeadColor.background(context),
              content: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 40.r,
                        backgroundImage: form.imagePath != null &&
                            File(form.imagePath!).existsSync()
                            ? FileImage(File(form.imagePath!))
                            : null,
                        child: form.imagePath == null
                            ? Icon(Icons.person, size: 40.sp, color: Colors.white)
                            : null,
                      ),
                      SizedBox(height: 8.h),
                      TextButton.icon(
                        icon: Icon(Icons.image, color: HeadColor.secondary, size: 18.sp),
                        label: Text(
                          'Pick Image',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                            color: HeadColor.secondary,
                            fontSize: 16.sp,
                          ),
                        ),
                        onPressed: () async {
                          final pickedPath = await pickAndSaveImage();
                          if (pickedPath != null) {
                            form.setImagePath(pickedPath);
                          }
                        },
                      ),
                      SizedBox(height: 8.h),
                      TextFormField(
                        initialValue: form.name,
                        decoration: InputDecoration(
                          labelText: 'Name',
                          labelStyle: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                            color: HeadColor.text(context),
                            fontSize: 16.sp,
                          ),
                        ),
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          color: HeadColor.text(context),
                          fontSize: 16.sp,
                        ),
                        validator: (val) =>
                        val == null || val.isEmpty ? 'Enter name' : null,
                        onChanged: (val) => form.setName(val),
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        children: [
                          Checkbox(
                            value: form.isYearKnown,
                            onChanged: (val) =>
                                form.toggleYearKnown(val ?? false),
                            activeColor: HeadColor.secondary,
                            materialTapTargetSize:
                            MaterialTapTargetSize.shrinkWrap,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            'Year Known',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              color: HeadColor.text(context),
                              fontSize: 16.sp,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8.h),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: HeadColor.secondary,
                          padding: EdgeInsets.symmetric(
                              vertical: 12.h, horizontal: 16.w),
                        ),
                        onPressed: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate:
                            form.birthDate ?? DateTime.now(),
                            firstDate: DateTime(1900),
                            lastDate: DateTime(2100),
                            builder: (context, child) {
                              return Theme(
                                data: Theme.of(context).copyWith(
                                  colorScheme: ColorScheme.light(
                                    primary: HeadColor.secondary,
                                    onPrimary: Colors.white,
                                    onSurface: HeadColor.text(context),
                                  ),
                                  textButtonTheme: TextButtonThemeData(
                                    style: TextButton.styleFrom(
                                      foregroundColor:
                                      HeadColor.secondary,
                                    ),
                                  ),
                                ),
                                child: child!,
                              );
                            },
                          );
                          if (picked != null) {
                            form.setBirthDate(picked);
                          }
                        },
                        child: Text(
                          form.birthDate == null
                              ? 'Select Birth Date'
                              : form.isYearKnown
                              ? '${DateFormat('MMM d, y').format(form.birthDate!)}'
                              : '${DateFormat('MMM d').format(form.birthDate!)}',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                            color: Colors.white,
                            fontSize: 15.sp,
                          ),
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Notify Me:',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.bold,
                            color: HeadColor.text(context),
                            fontSize: 16.sp,
                          ),
                        ),
                      ),
                      ...NotifyOption.values
                          .where((option) => option != NotifyOption.multiple)
                          .map(
                            (option) => CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          controlAffinity:
                          ListTileControlAffinity.leading,
                          title: Text(
                            option.name,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              color: HeadColor.text(context),
                              fontSize: 16.sp,
                            ),
                          ),
                          value: form.selectedNotifyOptions
                              .contains(option),
                          onChanged: (val) =>
                              form.toggleNotifyOption(
                                  option, val ?? false),
                          activeColor: HeadColor.secondary,
                          dense: true,
                        ),
                      )
                          .toList(),
                      if (form.selectedNotifyOptions
                          .contains(NotifyOption.custom))
                        Column(
                          children: [
                            ...form.customReminders.map(
                                  (r) => ListTile(
                                title: Text(
                                  '${DateFormat('MMM dd').format(r.date)} at ${r.hour}:${r.minute.toString().padLeft(2, '0')}',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w400,
                                    color: HeadColor.text(context),
                                    fontSize: 16.sp,
                                  ),
                                ),
                                trailing: IconButton(
                                  icon: Icon(Icons.delete,
                                      color: Colors.red.shade900),
                                  iconSize: 20.sp,
                                  onPressed: () =>
                                      form.removeCustomReminder(r),
                                ),
                                contentPadding:
                                EdgeInsets.symmetric(horizontal: 0.w),
                                dense: true,
                              ),
                            ),
                            TextButton.icon(
                              icon: Icon(Icons.add,
                                  color: HeadColor.secondary,
                                  size: 20.sp),
                              label: Text(
                                'Add Reminder',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.bold,
                                  color: HeadColor.secondary,
                                  fontSize: 16.sp,
                                ),
                              ),
                              onPressed: () async {
                                final pickedDate = await showDatePicker(
                                  context: context,
                                  initialDate: DateTime.now(),
                                  firstDate: DateTime(1900),
                                  lastDate: DateTime(
                                      DateTime.now().year, 12, 31),
                                );
                                if (pickedDate != null) {
                                  final pickedTime =
                                  await showTimePicker(
                                    context: context,
                                    initialTime: TimeOfDay.now(),
                                  );
                                  if (pickedTime != null) {
                                    form.addCustomReminder(Reminder(
                                      date: pickedDate,
                                      hour: pickedTime.hour,
                                      minute: pickedTime.minute,
                                    ));
                                  }
                                }
                              },
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(false),
                  child: Text(
                    'Cancel',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.bold,
                      color: Colors.red.shade900,
                      fontSize: 16.sp,
                    ),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: HeadColor.secondary,
                    padding: EdgeInsets.symmetric(
                        vertical: 12.h, horizontal: 20.w),
                  ),
                  onPressed: () async {
                    if (!_formKey.currentState!.validate()) return;
                    if (form.birthDate == null) return;

                    final updatedBirthday = Birthday(
                      name: form.name,
                      birthDate: form.birthDate!,
                      birthTime: DateTime(
                        form.birthDate!.year,
                        form.birthDate!.month,
                        form.birthDate!.day,
                        0,
                        0,
                      ),
                      imagePath: form.imagePath,
                      birthYear: form.isYearKnown
                          ? form.birthDate!.year
                          : null,
                      notifyOptionIndexes: form.selectedNotifyOptions
                          .map((e) => e.index)
                          .toList(),
                      customReminders:
                      form.selectedNotifyOptions.contains(
                          NotifyOption.custom)
                          ? form.customReminders
                          : null,
                      notificationId: originalBirthday.notificationId,
                    );

                    await NotificationService
                        .cancelReminder(originalBirthday);
                    await birthdayBox.put(birthdayKey, updatedBirthday);
                    await NotificationService
                        .scheduleReminder(updatedBirthday);

                    Navigator.of(ctx).pop(true);
                  },
                  child: Text(
                    'Save',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.bold,
                      color: HeadColor.text(context),
                      fontSize: 16.sp,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      );
    },
  );
}
