/// Date labels without `intl` (English, as in the design).
library;

const List<String> monthShort = <String>[
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

const List<String> monthLong = <String>[
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

const List<String> weekdayShort = <String>[
  'Mon',
  'Tue',
  'Wed',
  'Thu',
  'Fri',
  'Sat',
  'Sun',
];

DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

bool isSameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

/// "Dec 2026"
String formatMonthYear(DateTime d) => '${monthShort[d.month - 1]} ${d.year}';

/// "December 2026"
String formatMonthYearLong(DateTime d) => '${monthLong[d.month - 1]} ${d.year}';

/// "Dec 20, 2026"
String formatDate(DateTime d) =>
    '${monthShort[d.month - 1]} ${d.day}, ${d.year}';

/// "1:12 PM"
String formatTime(DateTime d) => formatMinutes(d.hour * 60 + d.minute);

/// Minutes after midnight → "8:00 PM".
String formatMinutes(int minutes) {
  final int h = minutes ~/ 60;
  final int m = minutes % 60;
  final int h12 = h % 12 == 0 ? 12 : h % 12;
  return '$h12:${m.toString().padLeft(2, '0')} ${h < 12 ? 'AM' : 'PM'}';
}

/// Activity day header: "Today · Tue 23", "Yesterday · Mon 22",
/// "Fri 20" this month, "Sun 21 Nov" earlier (or "Sun 21 Dec 2025" in another year).
String formatDayHeader(DateTime day, DateTime now) {
  final String weekday = '${weekdayShort[day.weekday - 1]} ${day.day}';
  if (isSameDay(day, now)) return 'Today · $weekday';
  if (isSameDay(day, now.subtract(const Duration(days: 1)))) {
    return 'Yesterday · $weekday';
  }
  if (day.year == now.year && day.month == now.month) return weekday;
  final String month = monthShort[day.month - 1];
  return day.year == now.year
      ? '$weekday $month'
      : '$weekday $month ${day.year}';
}

/// "Today" / "Dec 20" / "Dec 20, 2025"
String formatShortDay(DateTime d, DateTime now) {
  if (isSameDay(d, now)) return 'Today';
  return d.year == now.year
      ? '${monthShort[d.month - 1]} ${d.day}'
      : formatDate(d);
}

/// "Today, 1:12 PM" / "Dec 20, 2026, 9:41 PM"
String formatDateTime(DateTime d, DateTime now) {
  final String date = isSameDay(d, now) ? 'Today' : formatDate(d);
  return '$date, ${formatTime(d)}';
}

/// "Just now" within a minute, otherwise the time.
String formatRelativeTime(DateTime d, DateTime now) {
  final Duration ago = now.difference(d);
  if (!ago.isNegative && ago < const Duration(minutes: 1)) return 'Just now';
  return formatTime(d);
}
