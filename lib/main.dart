
import 'package:birthbuddy/screen/splash_screen.dart';
import 'package:birthbuddy/utils/duration_adapter.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:hive/hive.dart';
import 'package:device_preview_plus/device_preview_plus.dart';
import 'package:timezone/data/latest.dart' as tz;

import 'model/birthday.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
FlutterLocalNotificationsPlugin();

late Box<Birthday> birthdayBox;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  tz.initializeTimeZones();

  await Hive.initFlutter();
  Hive.registerAdapter(BirthdayAdapter());
  Hive.registerAdapter(DurationAdapter());

  // ✅ Fix corrupted entries (DEV ONLY)
  //await Hive.deleteBoxFromDisk('birthdays');

  final birthdayBox = await Hive.openBox<Birthday>('birthdays');

  // Initialize Notifications
  const initializationSettingsAndroid = AndroidInitializationSettings('@mipmap/ic_launcher');
  const initializationSettings = InitializationSettings(android: initializationSettingsAndroid);
  await flutterLocalNotificationsPlugin.initialize(initializationSettings);

  const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'birthday_channel',
    'Birthday Notifications',
    description: 'Reminders for birthdays',
    importance: Importance.high,
  );

  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(channel);


  runApp(
    DevicePreview(
      enabled: !kReleaseMode, // Disable in release mode
      builder: (context) => MyApp(birthdayBox: birthdayBox),
    ),
  );
}



class MyApp extends StatelessWidget {
  final Box<Birthday> birthdayBox;

  const MyApp({super.key, required this.birthdayBox});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(splashFactory: InkRipple.splashFactory),
        home: firstScreen(),
            //birthdayBox: birthdayBox),
      ),
    );
  }
}

