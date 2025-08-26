class DateHelpers {
  static DateTime getCurrentDate() {
    DateTime today = DateTime.now();
    return DateTime.utc(today.year, today.month, today.day);
  }
}
