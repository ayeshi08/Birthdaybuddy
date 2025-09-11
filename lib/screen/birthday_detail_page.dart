import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive/hive.dart';

import '../model/birthday.dart';
import '../theme/head_color.dart';
import '../utils/calculate_age.dart';
import '../utils/getZodaicSign.dart';
import '../widget/custom_app_drawer.dart';
import '../widget/custom_appbar.dart';
import '../widget/edit_birthday_dialouge.dart';

class BirthdayDetailPage extends StatefulWidget {
  final int birthdayKey;
  final VoidCallback onDelete;

  const BirthdayDetailPage({
    Key? key,
    required this.birthdayKey,
    required this.onDelete,
  }) : super(key: key);

  @override
  State<BirthdayDetailPage> createState() => _BirthdayDetailPageState();
}

class _BirthdayDetailPageState extends State<BirthdayDetailPage> {
  late Box<Birthday> birthdayBox;
  Birthday? birthday;

  @override
  void initState() {
    super.initState();
    birthdayBox = Hive.box<Birthday>('birthdays');
    birthday = birthdayBox.get(widget.birthdayKey);
  }

  void refreshBirthday() {
    setState(() {
      birthday = birthdayBox.get(widget.birthdayKey);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (birthday == null) {
      return Scaffold(
        appBar: AppBar(title: const Text("Birthday Not Found")),
        drawer:  CustomAppDrawer( birthdayBox: Hive.box<Birthday>('birthdays'),),
        body: Center(child: Text("Birthday not found.")),
      );
    }

    final isYearKnown = birthday!.birthYear != null;
    final age = calculateAge(birthday!.birthDate, isYearKnown) ?? '--';
    final zodiacSymbol = getZodiacSign(birthday!.birthDate);
    final zodiacName = getZodiacName(birthday!.birthDate.month, birthday!.birthDate.day);

    return Scaffold(
      appBar:  const CustomAppBar(
        title: 'Birthday Detail',
        backgroundColor: HeadColor.secondary, // or Colors.red.shade900
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (birthday!.imagePath != null &&
                birthday!.imagePath!.isNotEmpty &&
                File(birthday!.imagePath!).existsSync())
              CircleAvatar(
                radius: 60.r,
                backgroundImage: FileImage(File(birthday!.imagePath!)),
              )
            else
              CircleAvatar(
                radius: 60.r,
                backgroundColor: HeadColor.secondary,
                child: Text(
                  zodiacSymbol,
                  style: TextStyle(fontSize: 36.sp),
                ),
              ),
            SizedBox(height: 16.h),
            Text(
              birthday!.name,
              style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8.h),
            Column(crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 8.h),
                Text('Age: $age', style: TextStyle(fontSize: 16.sp)),
                SizedBox(height: 8.h),
                Text('Zodiac: $zodiacName $zodiacSymbol', style: TextStyle(fontSize: 16.sp)),
                SizedBox(height: 8.h),
                Text(
                  'Date of Birth: ${isYearKnown ? birthday!.birthDate.toLocal().toString().split(" ")[0] : birthday!.birthDate.toLocal().toString().substring(5, 10)}',
                  style: TextStyle(fontSize: 16.sp),
                ),
              ],
            ),

            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () async {
                    final updated = await showEditBirthdayDialog(
                      context,
                      birthdayBox,
                      widget.birthdayKey,
                      birthday!,
                    );

                    if (updated == true) {
                      refreshBirthday(); // Will now trigger after save from dialog
                    }


                  },
                  icon: const Icon(Icons.edit, color: Colors.black),
                  label: Text('Edit', style: TextStyle(fontSize: 16.sp, color: Colors.black)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: HeadColor.secondary,
                    padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: widget.onDelete,
                  icon: const Icon(Icons.delete, color: Colors.white),
                  label: Text('Delete', style: TextStyle(fontSize: 16.sp, color: Colors.white)),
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
