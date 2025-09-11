import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../utils/birthday_filter_util.dart';

final birthdayFilterProvider = StateProvider<BirthdayFilterOption>((ref) => BirthdayFilterOption.all);
final customMonthProvider = StateProvider<int?>((ref) => null);
