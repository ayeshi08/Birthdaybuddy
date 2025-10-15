import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';

import '../model/birthday.dart';
import '../provider/birthday_list_provider.dart';
import '../provider/theme_provider.dart';
import '../theme/head_color.dart';
import '../utils/calculate_age.dart' as age_utils;
import '../utils/getZodaicSign.dart';
import '../utils/notificationScheduling_service.dart';
import '../utils/notification_checker.dart';
import '../widget/add_birthday_dialouge.dart' as addDialog;
import '../widget/custom_app_drawer.dart';
import '../widget/custom_appbar.dart';
import '../widget/edit_birthday_dialouge.dart' as editDialog;
import 'birthday_detail_page.dart';

enum BirthdayFilterOption {
  all,
  today,
  thisMonth,
  customize,
}

class HomeScreen extends ConsumerStatefulWidget {

  final Box<Birthday> birthdayBox;
  HomeScreen({Key? key, required this.birthdayBox}) : super(key: key);

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late Box<Birthday> birthdayBox;

  // Selected filter and customized month
  BirthdayFilterOption selectedFilter = BirthdayFilterOption.all;
  int? selectedCustomMonth; // 1 = January ... 12 = December

  final List<String> monthNames = const [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December'
  ];

  @override
  void initState() {
    super.initState();
    birthdayBox = widget.birthdayBox;

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    NotificationService.initializeService(); // Initialize notifications
    checkForNotifications(birthdayBox); // Reschedule missed notifications
  }

  bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && date.month == now.month && date.day == now.day;
  }

  List<Birthday> getFilteredBirthdays(List<Birthday> allBirthdays) {
    final now = DateTime.now();

    switch (selectedFilter) {
      case BirthdayFilterOption.today:
        return allBirthdays.where((b) {
          final bday = DateFormat('MM-dd').format(b.birthDate);
          final today = DateFormat('MM-dd').format(now);
          return bday == today;
        }).toList();

      case BirthdayFilterOption.thisMonth:
        return allBirthdays.where((b) => b.birthDate.month == now.month).toList();

      case BirthdayFilterOption.customize:
        if (selectedCustomMonth == null) return [];
        return allBirthdays.where((b) => b.birthDate.month == selectedCustomMonth).toList();

      case BirthdayFilterOption.all:
      default:
        return allBirthdays;
    }
  }


  Future<void> _showEditBirthdayDialog(Birthday birthday, int index) async {
    await editDialog.showEditBirthdayDialog(context, birthdayBox, index, birthday);
    //setState(() {});

    final updatedBirthday = birthdayBox.getAt(index);
    if (updatedBirthday != null) {
      await NotificationService.cancelReminder(birthday);
      await NotificationService.scheduleReminder(updatedBirthday);
    }
  }

  Future<void> _showAddBirthdayDialog() async {
    final previousLength = birthdayBox.length;
    await addDialog.AddBirthdayDialog.showAddBirthdayDialog(context, birthdayBox);

    if (birthdayBox.length > previousLength) {
      final newBirthday = birthdayBox.getAt(birthdayBox.length - 1);
      if (newBirthday != null) {
        await NotificationService.scheduleReminder(newBirthday);
        setState(() {});
      }
    }
  }

  Widget _buildLeadingWidget(Birthday birthday) {
    if (birthday.imagePath != null &&
        birthday.imagePath!.isNotEmpty &&
        File(birthday.imagePath!).existsSync()) {
      return CircleAvatar(
        radius: 28.r,
        backgroundImage: FileImage(File(birthday.imagePath!)),
      );
    } else {
      final emoji = getZodiacSign(birthday.birthDate);
      return CircleAvatar(
        radius: 28.r,
        backgroundColor: HeadColor.secondary,
        child: Text(
          emoji,
          style: TextStyle(
            fontSize: 28.sp,
            fontFamily: 'Poppins',
          ),
        ),
      );
    }
  }

  // Show month picker popup immediately after selecting customize
  void _onFilterChanged(BirthdayFilterOption? newValue) async {
    if (newValue == null) return;
    if (newValue == BirthdayFilterOption.customize) {
      final selectedMonth = await showMenu<int>(
        context: context,
        position: RelativeRect.fromLTRB(
          100.w,
          MediaQuery.of(context).size.height - 200.h,
          100.w,
          100.h,
        ),
        items: List.generate(12, (index) {
          return PopupMenuItem<int>(
            value: index + 1,
            child: Text(
              monthNames[index],
              style: TextStyle(
                fontSize: 16.sp,
                fontFamily: 'Poppins',
              ),
            ),
          );
        }),
      );

      if (selectedMonth != null) {
        setState(() {
          selectedFilter = newValue;
          selectedCustomMonth = selectedMonth;
        });
      } else {
        setState(() {
          selectedFilter = BirthdayFilterOption.all;
          selectedCustomMonth = null;
        });
      }
    } else {
      setState(() {
        selectedFilter = newValue;
        selectedCustomMonth = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final birthdayList = ref.watch(birthdayListProvider);
    final filteredBirthdays = getFilteredBirthdays(birthdayList);

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: const CustomAppBar(
        title: 'Home',
        backgroundColor: HeadColor.secondary,
      ),
      drawer: CustomAppDrawer(
        birthdayBox: Hive.box<Birthday>('birthdays'),
      ),
      body: Column(
        children: [
          SizedBox(height: 24.h),

          // Dropdown menu
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: selectedFilter == BirthdayFilterOption.customize ? 150.w : 260.w,
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 1.h),
                decoration: BoxDecoration(
                  color: HeadColor.background(context),
                  border: Border.all(color: HeadColor.secondary, width: 1.5.w),
                  borderRadius: BorderRadius.circular(20.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6.r,
                      offset: Offset(0, 3.h),
                    ),
                  ],
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<BirthdayFilterOption>(
                    value: selectedFilter,
                    isExpanded: true,
                    icon: Icon(Icons.arrow_drop_down, color: HeadColor.secondary, size: 24.sp),
                    style: TextStyle(
                      color: HeadColor.text(context),
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                      fontFamily: 'Poppins',
                    ),
                    items: [
                      const DropdownMenuItem(
                        value: BirthdayFilterOption.all,
                        child: Text(
                          'All Birthdays',
                          style: TextStyle(fontFamily: 'Poppins'),
                        ),
                      ),
                      const DropdownMenuItem(
                        value: BirthdayFilterOption.today,
                        child: Text(
                          'Today\'s Birthdays',
                          style: TextStyle(fontFamily: 'Poppins'),
                        ),
                      ),
                      const DropdownMenuItem(
                        value: BirthdayFilterOption.thisMonth,
                        child: Text(
                          'This Month',
                          style: TextStyle(fontFamily: 'Poppins'),
                        ),
                      ),
                      const DropdownMenuItem(
                        value: BirthdayFilterOption.customize,
                        child: Text(
                          'Customize',
                          style: TextStyle(fontFamily: 'Poppins'),
                        ),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          selectedFilter = value;
                          if (value != BirthdayFilterOption.customize) {
                            selectedCustomMonth = null;
                          }
                        });
                      }
                    },
                  ),
                ),
              ),

              SizedBox(width: 16.w),

              if (selectedFilter == BirthdayFilterOption.customize)
                OutlinedButton(
                  onPressed: () async {
                    final pickedMonth = await showDialog<int>(
                      context: context,
                      builder: (ctx) {
                        return SimpleDialog(
                          title: Text(
                            'Select Month',
                            style: TextStyle(fontSize: 18.sp, fontFamily: 'Poppins'),
                          ),
                          children: List.generate(12, (index) {
                            final monthName = monthNames[index];
                            return SimpleDialogOption(
                              child: Text(monthName, style: TextStyle(fontSize: 16.sp, fontFamily: 'Poppins')),
                              onPressed: () => Navigator.pop(ctx, index + 1),
                            );
                          }),
                        );
                      },
                    );

                    if (pickedMonth != null) {
                      setState(() {
                        selectedCustomMonth = pickedMonth;
                      });
                    }
                  },
                  child: Text(
                    selectedCustomMonth != null
                        ? monthNames[selectedCustomMonth! - 1]
                        : 'Select Month',
                    style: TextStyle(color: HeadColor.secondary, fontSize: 16.sp, fontFamily: 'Poppins'),
                  ),
                ),
            ],
          ),

          Expanded(
            child: filteredBirthdays.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    selectedFilter == BirthdayFilterOption.customize && selectedCustomMonth != null
                        ? 'No birthdays for ${monthNames[selectedCustomMonth! - 1]}'
                        : selectedFilter == BirthdayFilterOption.thisMonth
                        ? 'No birthdays this month'
                        : selectedFilter == BirthdayFilterOption.today
                        ? 'No birthdays today'
                        : 'No birthdays yet.',
                    style: TextStyle(color: HeadColor.text(context), fontSize: 16.sp, fontFamily: 'Poppins'),
                  ),
                  SizedBox(height: 10.h),
                  Icon(Icons.sentiment_dissatisfied, size: 40.sp, color: Colors.grey),
                ],
              ),
            )
                : ListView.builder(
              itemCount: filteredBirthdays.length,
              itemBuilder: (_, index) {
                final birthday = filteredBirthdays[index];
                final boxIndex = birthday.key is int ? birthday.key as int : index;
                if (birthday == null) return const SizedBox.shrink();

                final bool isYearKnown = birthday.birthDate.year != 1900;
                final age = age_utils.calculateAgeDetailed(birthday.birthDate, isYearKnown);

                final zodiacSymbol = getZodiacSign(birthday.birthDate);
                final zodiacName = getZodiacName(
                  birthday.birthDate.month,
                  birthday.birthDate.day,
                );

                final bool yearKnown = birthday.birthYear != null;

                final birthDateStr = yearKnown
                    ? DateFormat.yMMMMd().format(birthday.birthDate)
                    : DateFormat.MMMd().format(birthday.birthDate);

                final bool isBirthdayToday = isToday(birthday.birthDate);

                Widget listTileContent = InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BirthdayDetailPage(
                          birthdayKey: birthday.key is int ? birthday.key as int : 0,
                          onDelete: () async {
                            await Hive.box<Birthday>('birthdays').delete(birthday.key);
                            await NotificationService.cancelReminder(birthday); // cancel scheduled notifications
                            ref.read(birthdayListProvider.notifier).deleteBirthdayByKey(birthday.key);
                            Navigator.pop(context);

                            // 🟢 Call setState to update UI
                            // setState(() {});
                          },
                        ),
                      ),
                    );
                  },
                  child: ListTile(
                    contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                    leading: Stack(
                      children: [
                        _buildLeadingWidget(birthday),
                        if (isBirthdayToday)
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Icon(Icons.cake, color: Colors.red.shade700, size: 25.sp),
                          ),
                      ],
                    ),
                    title: Text(
                      birthday.name,
                      style: TextStyle(
                        color: HeadColor.text(context),
                        fontWeight: FontWeight.bold,
                        fontSize: 18.sp,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          birthDateStr,
                          style: TextStyle(color: HeadColor.text(context), fontSize: 14.sp, fontFamily: 'Poppins'),
                        ),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.edit, color: HeadColor.secondary, size: 22.sp),
                          onPressed: () => _showEditBirthdayDialog(birthday, boxIndex),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: HeadColor.error, size: 22.sp),
                          onPressed: () async {
                            final confirm = await showDialog<bool>(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                backgroundColor: HeadColor.background(context),
                                title: Text(
                                  'Delete Birthday',
                                  style: TextStyle(color: HeadColor.text(context), fontSize: 18.sp, fontFamily: 'Poppins'),
                                ),
                                content: Text(
                                  'Delete ${birthday.name}?',
                                  style: TextStyle(color: HeadColor.text(context), fontSize: 16.sp, fontFamily: 'Poppins'),
                                ),
                                actions: [
                                  TextButton(
                                    style: TextButton.styleFrom(backgroundColor: HeadColor.secondary),
                                    child: Text('Cancel', style: TextStyle(color: Colors.red, fontSize: 15.sp, fontFamily: 'Poppins')),
                                    onPressed: () => Navigator.of(ctx).pop(false),
                                  ),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(backgroundColor: HeadColor.secondary),
                                    child: Text('Delete', style: TextStyle(fontSize: 15.sp, color: HeadColor.text(context), fontFamily: 'Poppins')),
                                    onPressed: () => Navigator.of(ctx).pop(true),
                                  ),
                                ],
                              ),
                            );

                            if (confirm == true) {
                              await ref.read(birthdayListProvider.notifier).deleteBirthdayByKey(birthday.key);
                              await NotificationService.cancelReminder(birthday);
                              // No need for setState because Riverpod updates UI automatically
                            }
                          },
                        )
                      ],
                    ),
                  ),
                );

                final double tileHeight = 88.h;

                Widget card;

                if (isBirthdayToday) {
                  card = Card(
                    margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: Shimmer.fromColors(
                            period: const Duration(milliseconds: 7000),
                            baseColor: Colors.pink.shade200.withOpacity(0.6),
                            highlightColor: Colors.yellowAccent.shade400,
                            child: Container(
                              height: tileHeight - 12.h,
                              decoration: BoxDecoration(
                                color: Colors.yellow.shade100,
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                            ),
                          ),
                        ),
                        Positioned.fill(
                          child: Opacity(
                            opacity: 0.3,
                            child: Image.asset(
                              'assets/images/glitter.gif',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        listTileContent,
                      ],
                    ),
                  );
                } else {
                  card = Card(
                    color: HeadColor.card(context),
                    margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                    child: listTileContent,
                  );
                }

                return card;
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: HeadColor.secondary,
        onPressed: _showAddBirthdayDialog,
        child: Icon(Icons.add, color: Colors.white, size: 28.sp),
      ),
    );
  }
}
