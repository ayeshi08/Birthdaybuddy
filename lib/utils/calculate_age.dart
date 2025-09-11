int? calculateAge(DateTime birthDate, bool isYearKnown) {
  if (!isYearKnown) return null;

  final today = DateTime.now();

  // If birth date is in the future (even one day), return null
  if (birthDate.isAfter(today)) return null;

  int age = today.year - birthDate.year;

  if (today.month < birthDate.month ||
      (today.month == birthDate.month && today.day < birthDate.day)) {
    age--;
  }

  return age >= 0 ? age : null;
}
