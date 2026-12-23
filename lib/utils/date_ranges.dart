/// Date range presets for Activity filters. Ranges are [from, to).
enum DatePreset { allTime, thisMonth, lastMonth, threeMonths, thisYear, custom }

typedef DateRange = ({DateTime? from, DateTime? to});

String datePresetLabel(DatePreset p) => switch (p) {
  DatePreset.allTime => 'All time',
  DatePreset.thisMonth => 'This month',
  DatePreset.lastMonth => 'Last month',
  DatePreset.threeMonths => '3 months',
  DatePreset.thisYear => 'Year',
  DatePreset.custom => 'Custom',
};

/// The range for preset [p] as of [now]. Custom returns null bounds.
DateRange rangeOf(DatePreset p, DateTime now) => switch (p) {
  DatePreset.allTime || DatePreset.custom => (from: null, to: null),
  DatePreset.thisMonth => (
    from: DateTime(now.year, now.month),
    to: DateTime(now.year, now.month + 1),
  ),
  DatePreset.lastMonth => (
    from: DateTime(now.year, now.month - 1),
    to: DateTime(now.year, now.month),
  ),
  DatePreset.threeMonths => (
    from: DateTime(now.year, now.month - 2),
    to: DateTime(now.year, now.month + 1),
  ),
  DatePreset.thisYear => (from: DateTime(now.year), to: DateTime(now.year + 1)),
};

/// Which preset a range matches; [DatePreset.custom] when none does.
DatePreset presetOf(DateTime? from, DateTime? to, DateTime now) {
  for (final DatePreset p in DatePreset.values) {
    if (p == DatePreset.custom) continue;
    final DateRange r = rangeOf(p, now);
    if (r.from == from && r.to == to) return p;
  }
  return DatePreset.custom;
}
