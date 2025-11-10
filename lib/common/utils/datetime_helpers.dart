import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:timezone/standalone.dart' as timezone;

DateTime getDateNow() {
  final date = DateTime.now();

  return DateTime(date.year, date.month, date.day);
}

String dateParseToYmd(DateTime? date) {
  return DateFormat('yyyy-MM-dd').format(date ?? DateTime.now());
}

List<String> getStartAndEndDate(DateTime refs) {
  DateFormat formatter = DateFormat('yyyy-MM-dd');

  // Tanggal awal bulan
  DateTime startOfMonth = DateTime(refs.year, refs.month, 1);
  // Tanggal akhir bulan
  DateTime endOfMonth = DateTime(refs.year, refs.month + 1, 0);

  String dateStart = formatter.format(startOfMonth);
  String dateEnd = formatter.format(endOfMonth);

  return [dateStart, dateEnd];
}

String dateToIsoString({DateTime? date}) {
  return date?.toIso8601String() ?? DateTime.now().toIso8601String();
}

DateTime dateAddTime({
  DateTime? from,
  int? seconds,
  int? minutes,
  int? hours,
  int? days,
}) {
  DateTime resp = from ?? DateTime.now();

  if (seconds != null) {
    resp = resp.add(Duration(seconds: seconds));
  }
  if (minutes != null) {
    resp = resp.add(Duration(minutes: minutes));
  }
  if (hours != null) {
    resp = resp.add(Duration(hours: hours));
  }
  if (days != null) {
    resp = resp.add(Duration(days: days));
  }

  return resp;
}

// Function to get current time in hh:mm format
String getCurrentTime({DateTime? date}) {
  final now = date ?? DateTime.now();
  final formatter = DateFormat('HH:mm');
  return formatter.format(now);
}

// Function to get current date in Indonesian format
String getCurrentDate({DateTime? date}) {
  final now = date ?? DateTime.now();
  final formatter = DateFormat('EEEE, d MMMM yyyy', 'id_ID');
  return formatter.format(now);
}
String getCurrentDateWithTime({DateTime? date}) {
  final now = date ?? DateTime.now();
  final formatter = DateFormat('EEEE, d MMMM yyyy | HH:mm', 'id_ID');
  return formatter.format(now);
}

// Function to get current date in Indonesian format
String getCurrentDateWithoutDayWeek({DateTime? date}) {
  final now = date ?? DateTime.now();
  final formatter = DateFormat('d MMMM yyyy', 'id_ID');
  return formatter.format(now);
}

DateTime parseTz({DateTime? date, String tz = 'Asia/Jakarta'}) {
  var detroit = timezone.getLocation(tz);
  var now = timezone.TZDateTime.from(date ?? DateTime.now(), detroit);

  return DateTime.parse(now.toString().split('.').first);
}

String formatTimeOfDay(TimeOfDay timeOfDay) {
  final now = DateTime.now();
  final dt =
      DateTime(now.year, now.month, now.day, timeOfDay.hour, timeOfDay.minute);
  final format = DateFormat('HH:mm:ss');
  return format.format(dt);
}

DateTime convertTimeOfDayToDateTime(TimeOfDay timeOfDay, {DateTime? date}) {
  final now = date ?? DateTime.now();
  return DateTime(
      now.year, now.month, now.day, timeOfDay.hour, timeOfDay.minute);
}

int timeOfDayToMinutes(TimeOfDay time) {
  return time.hour * 60 + time.minute;
}

bool isDateGreater(DateTime first, DateTime second) {
  DateTime firstDate = DateTime(first.year, first.month, first.day);
  DateTime secondDate = DateTime(second.year, second.month, second.day);
  return firstDate.isAfter(secondDate);
}

bool isDateLower(DateTime first, DateTime second) {
  DateTime firstDate = DateTime(first.year, first.month, first.day);
  DateTime secondDate = DateTime(second.year, second.month, second.day);
  return firstDate.isBefore(secondDate);
}

/// Calculates the total hours between two TimeOfDay variables and returns the result rounded to the nearest whole number.
/// If endTime is not greater than startTime, returns 0.
int calculateRoundedHourDifference(TimeOfDay startTime, TimeOfDay endTime) {
  return calculateHourDifference(startTime, endTime).round();
}

/// Calculates the total hours between two TimeOfDay variables and returns the result to the nearest whole number.
/// If endTime is not greater than startTime, returns 0.
double calculateHourDifference(TimeOfDay startTime, TimeOfDay endTime) {
  // Convert TimeOfDay to minutes since midnight
  int startMinutes = startTime.hour * 60 + startTime.minute;
  int endMinutes = endTime.hour * 60 + endTime.minute;

  // Check if endTime is greater than startTime
  if (endMinutes <= startMinutes) {
    return 0;
  }

  // Calculate the difference in minutes
  int differenceMinutes = endMinutes - startMinutes;

  // Convert minutes to hours and round the result
  return differenceMinutes / 60.0;
}

/// Parses a string in the format "HH:mm" to a TimeOfDay object.
/// Returns null if the string is not in the correct format.
TimeOfDay? parseTimeOfDay(String timeString) {
  try {
    final parts = timeString.split(':');
    if (parts.length < 2) {
      return null;
    }
    final hour = int.parse(parts[0]);
    final minute = int.parse(parts[1]);

    return TimeOfDay(hour: hour, minute: minute);
  } catch (e) {
    return null;
  }
}

/// Compares two DateTime objects based on their dates only (ignoring time).
/// Returns true if the two dates are equal.
bool isDateEqual(DateTime first, DateTime second) {
  // Create a new DateTime object for the first date with time set to 00:00:00
  DateTime firstDate = DateTime(first.year, first.month, first.day);

  // Create a new DateTime object for the second date with time set to 00:00:00
  DateTime secondDate = DateTime(second.year, second.month, second.day);

  // Compare the two dates for equality
  return firstDate == secondDate;
}

/// Calculates the number of days between two DateTime objects.
/// Returns the number of days as an integer.
int calculateDateDifference(DateTime start, DateTime end) {
  // Create a new DateTime object for the start date with time set to 00:00:00
  DateTime startDate = DateTime(start.year, start.month, start.day);

  // Create a new DateTime object for the end date with time set to 00:00:00
  DateTime endDate = DateTime(end.year, end.month, end.day);

  // Calculate the difference in days
  int differenceInDays = endDate.difference(startDate).inDays;

  // Return the difference in days
  return differenceInDays;
}

List<String> getDateBeforeAndAfterMonth(DateTime refs) {
  DateFormat formatter = DateFormat('yyyy-MM-dd');

  // Tanggal awal bulan
  DateTime startOfMonth = DateTime(refs.year, refs.month, 0);
  // Tanggal akhir bulan
  DateTime endOfMonth = DateTime(refs.year, refs.month + 1, 1);

  String dateStart = formatter.format(startOfMonth);
  String dateEnd = formatter.format(endOfMonth);

  return [dateStart, dateEnd];
}

bool checkDifferentMonth(DateTime? startDate, DateTime? endDate) {
  if (startDate == null || endDate == null) return false;

  return startDate.month != endDate.month || startDate.year != endDate.year;
}

String calculateTimeDifference(TimeOfDay startTime, TimeOfDay endTime) {
  final startMinutes = startTime.hour * 60 + startTime.minute;
  final endMinutes = endTime.hour * 60 + endTime.minute;
  final differenceMinutes = endMinutes - startMinutes;

  final hours = differenceMinutes ~/ 60;
  final minutes = differenceMinutes % 60;

  return '$hours Jam $minutes Menit';
}

String getTimezoneLabel() {
  final offset = DateTime.now().timeZoneOffset;
  final hours = offset.inHours;
  final minutes = offset.inMinutes.remainder(60).abs();

  // Indonesia-specific labels
  if (hours == 7 && minutes == 0) return 'WIB';
  if (hours == 8 && minutes == 0) return 'WITA';
  if (hours == 9 && minutes == 0) return 'WIT';
  if (hours == 6 && minutes == 30) return 'MMT'; // Myanmar

  // Format other timezones
  final sign = hours >= 0 ? '+' : '-';
  final hourStr = hours.abs().toString().padLeft(2, '0');
  final minuteStr = minutes.toString().padLeft(2, '0');

  return 'UTC$sign$hourStr${minutes > 0 ? ':$minuteStr' : ''}';
}


List<Map<DateTime, bool>> generateCalendarMonth(int year, int month) {
  final firstDayOfMonth = DateTime(year, month, 1);
  final nextMonth =
      (month == 12) ? DateTime(year + 1, 1, 1) : DateTime(year, month + 1, 1);
  final lastDayOfMonth = nextMonth.subtract(const Duration(days: 1));

  List<Map<DateTime, bool>> result = [];

  // Padding awal (hari sebelum tanggal 1)
  final firstWeekday = firstDayOfMonth.weekday % 7; // Minggu = 0
  for (var i = 0; i < firstWeekday; i++) {
    final d = firstDayOfMonth.subtract(Duration(days: firstWeekday - i));
    result.add({d: false});
  }

  // Hari dalam bulan
  for (var i = 1; i <= lastDayOfMonth.day; i++) {
    result.add({DateTime(year, month, i): true});
  }

  // Padding akhir (hari setelah akhir bulan)
  final lastWeekday = lastDayOfMonth.weekday % 7;
  for (var i = 0; i < (6 - lastWeekday); i++) {
    final d = lastDayOfMonth.add(Duration(days: i + 1));
    result.add({d: false});
  }

  return result;
}

/// Build a month grid including previous/next month days
/// to fill complete weeks (7 days per row).
///
/// [year], [month] = target month
/// [firstWeekday] = start of the week (DateTime.sunday = 7, DateTime.monday = 1, etc.)
///
/// Returns a list of DateTime covering the grid.
List<DateTime> buildMonthGrid({
  required int year,
  required int month,
  int firstWeekday = DateTime.sunday, // default: week starts on Sunday
}) {
  assert(month >= 1 && month <= 12, 'month must be 1..12');

  final firstOfMonth = DateTime(year, month, 1);
  final daysInMonth = DateTime(year, month + 1, 0).day;

  // Normalize weekday (Sunday -> 0, Monday -> 1, ... Saturday -> 6)
  int normalizeWeekday(int w) => w == DateTime.sunday ? 0 : w;

  // Calculate how many leading days are needed from previous month
  final lead = (normalizeWeekday(firstOfMonth.weekday) -
          normalizeWeekday(firstWeekday) +
          7) %
      7;

  // Grid starts from this date
  final gridStart = firstOfMonth.subtract(Duration(days: lead));

  // Total cells required = multiple of 7
  final cellsNeeded = lead + daysInMonth;
  final gridCells = ((cellsNeeded + 6) ~/ 7) * 7;

  // (Optional) force 6 weeks (42 days) for consistent height:
  // final gridCells = 42;

  return List.generate(gridCells, (i) => gridStart.add(Duration(days: i)));
}

/// Returns the first and last date covered by [buildMonthGrid] using [reference].
///
/// Useful when you need to know the query range that backs the calendar grid.
/// The response map contains `startDate` and `endDate` keys with [DateTime]
/// values representing the earliest and latest cells in the grid.
Map<String, DateTime> getMonthGridRange({
  required DateTime reference,
  int firstWeekday = DateTime.sunday,
}) {
  final grid = buildMonthGrid(
    year: reference.year,
    month: reference.month,
    firstWeekday: firstWeekday,
  );

  return {
    'startDate': grid.first,
    'endDate': grid.last,
  };
}

String getMonthYear({DateTime? date}) {
  final now = date ?? DateTime.now();
  final formatter = DateFormat('MMMM yyyy', 'id_ID');
  return formatter.format(now);
}
