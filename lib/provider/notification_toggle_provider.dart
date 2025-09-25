import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/birthday.dart';
import '../notifier/birthday_notifier.dart';

final birthdayNotifierProvider = NotifierProvider.family<BirthdayNotifier, Birthday?, int>(
  BirthdayNotifier.new,
);
