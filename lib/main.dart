import 'dart:io';
import 'package:birthbuddy/provider/theme_provider.dart';
import 'package:birthbuddy/screen/splash_screen.dart';
import 'package:birthbuddy/utils/duration_adapter.dart';
import 'package:birthbuddy/utils/notificationScheduling_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:birthbuddy/utils/birthday_notification.dart';
import 'Theme/app_themes.dart';
import 'model/birthday.dart';
import 'model/reminder.dart';
import 'screen/home_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();  // Initialize Firebase

  // Make status bar transparent with dark icons (or light icons based on your background)
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: Colors.transparent, // transparent status bar
    statusBarIconBrightness: Brightness.dark, // icons color, change to light if background is dark
  ));

  // Initialize Hive and register adapters
  await Hive.initFlutter();
  Hive.registerAdapter(BirthdayAdapter());
  Hive.registerAdapter(DurationAdapter());
  Hive.registerAdapter(ReminderAdapter());



  // final appDocumentDir = await getApplicationDocumentsDirectory();
  //
  // Hive.init(appDocumentDir.path);
  // Hive.registerAdapter(BirthdayAdapter());
  // Hive.registerAdapter(ReminderAdapter());

  // ⚠️ This will delete all existing data. Use only in development!
 //await Hive.deleteBoxFromDisk('birthdays');

  // ✅ Now open a clean box
 // final birthdayBox = await Hive.openBox<Birthday>('birthdaysBox');
  // Open the Hive box for birthdays
  final birthdayBox = await Hive.openBox<Birthday>('birthdays');
  // await birthdayBox.clear(); // <-- This deletes all saved birthdays
  // print('✅ Hive box cleared');
  for (var b in birthdayBox.values) {
    print('Startup load: ${b.name}, imagePath: ${b.imagePath}');
    if (b.imagePath != null) {
      print('Image exists at startup: ${File(b.imagePath!).existsSync()}');
    }
  }

  // Initialize Awesome Notifications
  // AwesomeNotifications().createNotification(
  //   content: NotificationContent(
  //     id: 100,
  //     channelKey: 'birthday_channel',
  //     title: 'Birthday Reminder!',
  //     body: 'Come celebrate 🎂',
  //     notificationLayout: NotificationLayout.Default,
  //     backgroundColor: Colors.purple.shade50, // IF you want non-white background
  //     wakeUpScreen: true,
  //     category: NotificationCategory.Reminder,
  //
  //   ),
  // );


  // Ask for notification permission (Android 13+ and iOS)
  AwesomeNotifications().isNotificationAllowed().then((isAllowed) async {
    if (!isAllowed) {
      await AwesomeNotifications().requestPermissionToSendNotifications();
    }
  });
//
  NotificationService.initializeService();
  // Run the app inside ScreenUtilInit
  runApp(
    ProviderScope(
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        builder: (context, child) {
          return MyApp(birthdayBox: birthdayBox);
        },
      ),
    ),
  );
}

class MyApp extends ConsumerWidget {
  final Box<Birthday> birthdayBox;

  const MyApp({Key? key, required this.birthdayBox}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeNotifierProvider);
    return MaterialApp(
      title: 'Birthday Buddy',

      debugShowCheckedModeBanner: false,
      theme: HeadThemes.lightTheme,      // 👈 your custom light theme
      darkTheme: HeadThemes.darkTheme,   // 👈 your custom dark theme
      themeMode: ThemeMode.system,  // Auto-switch
      home: SplashScreen(birthdayBox),
    );
  }
}
