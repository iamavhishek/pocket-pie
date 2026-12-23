import 'package:expense_manager_final/repositories/settings/settings_repo.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/services/lock/pin_store.dart';
import 'package:expense_manager_final/services/notifications/reminder_service.dart';

/// [SettingsRepo] backed by the local drift database.
class SettingsRepoImpl implements SettingsRepo {
  SettingsRepoImpl(
    this._db, {
    required this._reminders,
    required this._pinStore,
  });

  final AppDatabase _db;
  final ReminderService _reminders;
  final PinStore _pinStore;

  @override
  Future<SettingsEntry> fetch() => _db.settingsDao.get();

  @override
  Future<void> setCurrency({required String code, required String symbol}) =>
      _db.settingsDao.setCurrency(code: code, symbol: symbol);

  @override
  Future<void> setTheme(ThemePreference theme) =>
      _db.settingsDao.setTheme(theme);

  @override
  Future<void> setProfile({required String name, required String email}) =>
      _db.settingsDao.setProfile(name: name, email: email);

  @override
  Future<void> setReminder({required bool enabled, int? minutes}) async {
    await _db.settingsDao.setReminder(enabled: enabled, minutes: minutes);
    await syncReminder();
  }

  @override
  Future<bool> requestReminderPermission() => _reminders.requestPermission();

  @override
  Future<void> syncReminder() async {
    final SettingsEntry s = await _db.settingsDao.get();
    if (s.reminderEnabled) {
      await _reminders.scheduleDaily(s.reminderMinutes);
    } else {
      await _reminders.cancel();
    }
  }

  @override
  Future<void> finishOnboarding(OnboardingSetup setup) => _db
      .transaction(() async {
        await _db.settingsDao.setCurrency(
          code: setup.currencyCode,
          symbol: setup.currencySymbol,
        );
        await _db.sourcesDao.add(
          name: setup.sourceName,
          type: setup.sourceType,
          openingBalance: setup.openingBalance,
        );
        await _db.categoriesDao.addStarters(setup.categories);
        await _db.settingsDao.setReminder(
          enabled: setup.reminderEnabled,
          minutes: setup.reminderMinutes,
        );
        await _db.settingsDao.completeOnboarding();
      })
      .then((_) => syncReminder());

  @override
  Future<void> eraseAll() async {
    await _db.eraseAll();
    await _pinStore.clear();
    await _reminders.cancel();
  }
}
