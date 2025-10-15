import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/birthday.dart';
import '../notifier/single_birthday_notifier.dart';

final birthdayNotifierProvider = NotifierProvider.family<BirthdayNotifier, Birthday?, int>(
  BirthdayNotifier.new,
);
