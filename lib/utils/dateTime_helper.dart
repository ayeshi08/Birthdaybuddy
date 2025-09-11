import 'package:flutter/material.dart';

/// Helper to get the next notification date based on explicit month, day, hour, and minute.
/// If the date/time this year has already passed, schedule it for next year.
DateTime getNextNotifyDate({
  required int notifyMonth,
  required int notifyDay,
  required int notifyHour,
  required int notifyMinute,
}) {
  final now = DateTime.now();

  DateTime notifyDateTimeThisYear = DateTime(
    now.year,
    notifyMonth,
    notifyDay,
    notifyHour,
    notifyMinute,
  );

  // If the notification time this year is before now, schedule for next year
  if (notifyDateTimeThisYear.isBefore(now)) {
    notifyDateTimeThisYear = DateTime(
      now.year + 1,
      notifyMonth,
      notifyDay,
      notifyHour,
      notifyMinute,
    );
  }

  return notifyDateTimeThisYear;
}
