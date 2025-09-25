import 'package:share_plus/share_plus.dart';

void shareApp() {
  const String shareText =
      'Check out this awesome Birthday Reminder app on GitHub! 🚀\n\n'
      'https://github.com/ayeshi08/Birthdaybuddy.git';

  Share.share(shareText);
}
