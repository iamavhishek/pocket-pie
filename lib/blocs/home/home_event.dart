part of 'home_bloc.dart';

@freezed
sealed class HomeEvent with _$HomeEvent {
  /// Fetches the selected month (the current month the first time).
  const factory HomeEvent.fetched() = HomeFetched;

  /// Switches month (month sheet) and fetches it. Any day in the month works.
  const factory HomeEvent.monthChanged(DateTime month) = HomeMonthChanged;
}
