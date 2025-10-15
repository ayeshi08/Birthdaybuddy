import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';

import '../model/birthday.dart';
import '../provider/notification_toggle_provider.dart';
import '../theme/head_color.dart';
import '../utils/calculate_age.dart';
import '../utils/getZodaicSign.dart';
import '../widget/custom_app_drawer.dart';
import '../widget/custom_appbar.dart';
import '../widget/edit_birthday_dialouge.dart';

class BirthdayDetailPage extends ConsumerWidget {
  final int birthdayKey;
  final VoidCallback onDelete;

  const BirthdayDetailPage({
    Key? key,
    required this.birthdayKey,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final birthday = ref.watch(birthdayNotifierProvider(birthdayKey));

    if (birthday == null) {
      return Scaffold(
        appBar: AppBar(title: const Text("Birthday Not Found")),
        body: Center(
          child: Text(
            "Birthday not found.",
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 16.sp,
              color: HeadColor.text(context),
            ),
          ),
        ),
      );
    }

    final isYearKnown = birthday.birthYear != null;
    final age = calculateAgeDetailed(birthday.birthDate, isYearKnown);

    final zodiacSymbol = getZodiacSign(birthday.birthDate);
    final zodiacName = getZodiacName(birthday.birthDate.month, birthday.birthDate.day);
    final customReminders = birthday.customReminders ?? [];

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Birthday Detail',
        backgroundColor: HeadColor.secondary,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (birthday.imagePath != null &&
                birthday.imagePath!.isNotEmpty &&
                File(birthday.imagePath!).existsSync())
              CircleAvatar(
                radius: 60.r,
                backgroundImage: FileImage(File(birthday.imagePath!)),
              )
            else
              CircleAvatar(
                radius: 60.r,
                backgroundColor: HeadColor.secondary,
                child: Text(
                  zodiacSymbol,
                  style: TextStyle(fontFamily: 'Poppins', fontSize: 36.sp),
                ),
              ),
            SizedBox(height: 16.h),

            Text(
              birthday.name,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: HeadColor.text(context),
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Age: $age',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16.sp,
                color: HeadColor.text(context),
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Zodiac: $zodiacName $zodiacSymbol',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16.sp,
                color: HeadColor.text(context),
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Date of Birth: ${isYearKnown ? DateFormat.yMMMMd().format(birthday.birthDate) : DateFormat.MMMd().format(birthday.birthDate)}',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16.sp,
                color: HeadColor.text(context),
              ),
            ),
            SizedBox(height: 20.h),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Notifications',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                    color: HeadColor.text(context),
                  ),
                ),
                Switch(
                  value: birthday.notificationsEnabled,
                  activeColor: Colors.green,
                  inactiveThumbColor: Colors.grey,
                  onChanged: (_) async {
                    final confirm = birthday.notificationsEnabled
                        ? await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        backgroundColor: HeadColor.background(ctx),
                        title: Text(
                          'Disable Notifications?',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            color: HeadColor.text(ctx),
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        content: Text(
                          'Are you sure you want to turn off notifications? You will not be reminded, but your reminder times will be saved.',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            color: HeadColor.text(ctx),
                            fontSize: 16.sp,
                          ),
                        ),
                        actions: [
                          TextButton(
                            child: Text(
                              'Cancel',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                color: HeadColor.secondary,
                                fontSize: 15.sp,
                              ),
                            ),
                            onPressed: () => Navigator.of(ctx).pop(false),
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: HeadColor.secondary,
                            ),
                            child: Text(
                              'Yes, Disable',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 15.sp,
                                color: HeadColor.text(ctx),
                              ),
                            ),
                            onPressed: () => Navigator.of(ctx).pop(true),
                          ),
                        ],
                      ),
                    )
                        : true;

                    if (confirm == true) {
                      await ref.read(birthdayNotifierProvider(birthdayKey).notifier).toggleNotifications();
                    }
                  },
                ),
              ],
            ),
            SizedBox(height: 10.h),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Reminder Times:',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: HeadColor.secondary,
                ),
              ),
            ),
            SizedBox(height: 8.h),

            Row(
              children: [
                Icon(Icons.notifications_active, color: Colors.orange, size: 20.sp),
                SizedBox(width: 8.w),
                Text(
                  'At birthday time: ${DateFormat.jm().format(birthday.birthTime)}',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14.sp,
                    color: HeadColor.text(context),
                  ),
                ),
              ],
            ),
            if (birthday.notifyOptionIndexes.contains(0))
              Row(
                children: [
                  Icon(Icons.access_time, color: Colors.blueAccent, size: 20.sp),
                  SizedBox(width: 8.w),
                  Text(
                    '1 hour before',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 14.sp,
                      color: HeadColor.text(context),
                    ),
                  ),
                ],
              ),
            if (birthday.notifyOptionIndexes.contains(1))
              Row(
                children: [
                  Icon(Icons.calendar_today, color: Colors.deepPurple, size: 20.sp),
                  SizedBox(width: 8.w),
                  Text(
                    '1 day before',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 14.sp,
                      color: HeadColor.text(context),
                    ),
                  ),
                ],
              ),
            if (customReminders.isNotEmpty)
              ...customReminders.map(
                    (r) => Row(
                  children: [
                    Icon(Icons.alarm, color: Colors.teal, size: 20.sp),
                    SizedBox(width: 8.w),
                    Text(
                      'Custom: ${DateFormat.yMd().format(r.date)} - ${r.hour.toString().padLeft(2, '0')}:${r.minute.toString().padLeft(2, '0')}',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14.sp,
                        color: HeadColor.text(context),
                      ),
                    ),
                  ],
                ),
              ),

            const Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () async {
                    final box = Hive.box<Birthday>('birthdays');
                    final updated = await showEditBirthdayDialog(
                      context,
                      box,
                      birthdayKey,
                      birthday,
                    );
                    if (updated == true) {
                      await ref.read(birthdayNotifierProvider(birthdayKey).notifier).refresh();
                    }
                  },
                  icon: Icon(Icons.edit, color: HeadColor.text(context), size: 20.sp),
                  label: Text(
                    'Edit',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 16.sp,
                      color: HeadColor.text(context),
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: HeadColor.secondary,
                    padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () async {
                    await ref.read(birthdayNotifierProvider(birthdayKey).notifier).deleteBirthday();
                    onDelete(); // callback to parent
                  },
                  icon: const Icon(Icons.delete, color: Colors.white),
                  label: Text(
                    'Delete',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 16.sp,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: HeadColor.error,
                    padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
