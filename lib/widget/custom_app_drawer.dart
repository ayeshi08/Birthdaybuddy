import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive/hive.dart';

import '../model/birthday.dart';
import '../provider/theme_provider.dart';
import '../screen/home_screen.dart';
import '../screen/wish_ideas_screen.dart';
import '../theme/head_color.dart';
import 'add_birthday_dialouge.dart';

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
      leading: Icon(icon, color: HeadColor.text(context)),
      title: Text(
        title,
        style: TextStyle(
          color: HeadColor.text(context),
          fontSize: 16.sp,
        ),
      ),
      onTap: onTap ?? () => Navigator.pop(context),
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
              style: TextStyle(color: Colors.black, fontSize: 22.sp),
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

          CustomDrawerItem(
            birthdayBox: birthdayBox,
            icon: Icons.notifications,
            title: 'Notification Settings',
          ),
          // Theme Toggle Row
          ListTile(
            leading: Icon(Icons.palette, color: HeadColor.text(context)),
            title: Text(
              'Theme',
              style: TextStyle(color: HeadColor.text(context), fontSize: 16.sp),
            ),
            trailing: Switch(
              value: isDark,
              onChanged: (value) {
                ref.read(themeNotifierProvider.notifier).toggleTheme(value);
              },
            ),
          ),
          CustomDrawerItem(
            birthdayBox: birthdayBox,
            icon: Icons.share,
            title: 'Share App',
          ),
          CustomDrawerItem(
            birthdayBox: birthdayBox,
            icon: Icons.help_outline,
            title: 'Help',
          ),
          CustomDrawerItem(
            birthdayBox: birthdayBox,
            icon: Icons.feedback,
            title: 'Feedback',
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
          ),
        ],
      ),
    );
  }
}
