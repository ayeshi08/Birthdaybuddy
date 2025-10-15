import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hive/hive.dart';
import 'package:share_plus/share_plus.dart';

import '../Theme/head_color.dart';
import '../model/birthday.dart';
import '../provider/theme_provider.dart';
import '../screen/feedback_screen.dart';
import '../screen/gift_suggestion_screen.dart';
import '../screen/help_screen.dart' hide HeadColor;
import '../screen/home_screen.dart';
import '../screen/notification_settings_screen.dart';
import '../screen/wish_ideas_screen.dart';
import '../utils/share_util.dart';

/// 🔹 Custom Drawer Item Widget
class CustomDrawerItem extends StatelessWidget {
  final Box<Birthday> birthdayBox;
  final IconData icon;
  final String title;
  final VoidCallback? onTap;

  const CustomDrawerItem({
    Key? key,
    required this.birthdayBox,
    required this.icon,
    required this.title,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: HeadColor.text(context), size: 24.sp),
      title: Text(
        title,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w400,
          color: HeadColor.text(context),
          fontSize: 16.sp,
        ),
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
      onTap: onTap ?? () => Navigator.pop(context),
      horizontalTitleGap: 12.w,
      minLeadingWidth: 32.w,
    );
  }
}

/// 🔹 Custom App Drawer Widget
class CustomAppDrawer extends ConsumerWidget {
  final Box<Birthday> birthdayBox;

  const CustomAppDrawer({
    Key? key,
    required this.birthdayBox,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeNotifierProvider);
    final isDark = themeMode == ThemeMode.dark;

    return Drawer(
      backgroundColor: HeadColor.background(context),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: HeadColor.secondary),
            child: Text(
              'Zodiac BirthBuddy',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontSize: 22.sp,
              ),
            ),
          ),
          CustomDrawerItem(
            birthdayBox: birthdayBox,
            icon: Icons.home,
            title: 'Home / Dashboard',
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => HomeScreen(birthdayBox: birthdayBox),
                ),
              );
            },
          ),

          // Theme Toggle Row
          ListTile(
            leading: Icon(Icons.palette, color: HeadColor.text(context), size: 24.sp),
            title: Text(
              'Theme',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w400,
                color: HeadColor.text(context),
                fontSize: 16.sp,
              ),
            ),
            trailing: Switch(
              value: isDark,
              onChanged: (value) {
                ref.read(themeNotifierProvider.notifier).toggleTheme(value);
              },
              activeTrackColor: HeadColor.secondary.withOpacity(0.5),
              activeColor: HeadColor.secondary,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
            horizontalTitleGap: 12.w,
            minLeadingWidth: 32.w,
            dense: true,
          ),
          CustomDrawerItem(
            birthdayBox: birthdayBox,
            icon: Icons.share,
            title: 'Share App',
            onTap: () {
              shareApp();
            },
          ),
          CustomDrawerItem(
            birthdayBox: birthdayBox,
            icon: Icons.help_outline,
            title: 'Help',
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => HelpPage(),
                ),
              );
            },
          ),
          CustomDrawerItem(
            birthdayBox: birthdayBox,
            icon: Icons.feedback,
            title: 'Feedback',
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FeedbackPage(),
                ),
              );
            },
          ),
          CustomDrawerItem(
            birthdayBox: birthdayBox,
            icon: Icons.lightbulb_outline,
            title: 'Wish Ideas',
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const WishIdeasScreen(),
                ),
              );
            },
          ),
          CustomDrawerItem(
            birthdayBox: birthdayBox,
            icon: Icons.card_giftcard,
            title: 'Gift Suggestions',
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => GiftSuggestionsScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

// void _shareApp(BuildContext context) {
//   const String appUrl = 'https://play.google.com/store/apps/details?id=com.example.yourapp'; // Replace this
//   Share.share(
//     '🎉 Check out this awesome Birthday App!\nDownload it now: $appUrl',
//     subject: 'Download the Birthday App!',
//   );
// }
