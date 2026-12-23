import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';

/// App preferences, onboarding and erase-all.
abstract interface class SettingsRepo {
  Future<SettingsEntry> fetch();

  Future<void> setCurrency({required String code, required String symbol});

  Future<void> setTheme(ThemePreference theme);

  /// Name and email on the profile card. Blank clears them.
  Future<void> setProfile({required String name, required String email});

  /// [minutes] after local midnight; 1200 = 8:00 PM. Schedules or cancels
  /// the notification too.
  Future<void> setReminder({required bool enabled, int? minutes});

  /// Asks the OS for notification permission. True if granted.
  Future<bool> requestReminderPermission();

  /// Re-applies the saved reminder to the OS (app start, after restore).
  Future<void> syncReminder();

  /// Saves the onboarding choices and marks onboarding done, all or nothing.
  Future<void> finishOnboarding(OnboardingSetup setup);

  /// Deletes all data, resets settings (onboarding shows again), clears
  /// the PIN and cancels the reminder.
  Future<void> eraseAll();
}
