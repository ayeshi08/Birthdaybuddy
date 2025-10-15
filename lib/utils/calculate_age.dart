String calculateAgeDetailed(DateTime birthDate, bool isYearKnown) {
  if (!isYearKnown) return '--';

  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final birth = DateTime(birthDate.year, birthDate.month, birthDate.day);

  if (!birth.isBefore(today)) return '--';

  Duration diff = today.difference(birth);

  int years = today.year - birth.year;
  int months = today.month - birth.month;
  int days = today.day - birth.day;

  if (days < 0) {
    months -= 1;
    final prevMonth = DateTime(today.year, today.month, 0); // Last day of previous month
    days += prevMonth.day;
  }

  if (months < 0) {
    years -= 1;
    months += 12;
  }

  if (years >= 1) {
    return '$years ${years == 1 ? "year" : "years"}';
  } else if (months >= 1) {
    return '$months ${months == 1 ? "month" : "months"} ${days > 0 ? "$days days" : ""}';
  } else {
    return '$days ${days == 1 ? "day" : "days"}';
  }
}
