import 'package:drift/drift.dart';

import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/tables.dart';

part 'settings_dao.g.dart';

/// The single app settings row (id 1), created with the database.
@DriftAccessor(tables: <Type>[AppSettings])
class SettingsDao extends DatabaseAccessor<AppDatabase>
    with _$SettingsDaoMixin {
  SettingsDao(super.attachedDatabase);

  static const int maxProfileNameLength = 50;
  static const int maxProfileEmailLength = 254;

  SimpleSelectStatement<$AppSettingsTable, SettingsEntry> get _row =>
      select(appSettings)..where(($AppSettingsTable s) => s.id.equals(1));

  Future<SettingsEntry> get() => _row.getSingle();

  /// Writes only the fields present in [changes].
  Future<void> save(AppSettingsCompanion changes) =>
      (update(appSettings)..where(($AppSettingsTable s) => s.id.equals(1)))
          .write(changes.copyWith(id: const Value<int>.absent()));

  Future<void> setCurrency({required String code, required String symbol}) =>
      save(
        AppSettingsCompanion(
          currencyCode: Value<String>(code),
          currencySymbol: Value<String>(symbol),
        ),
      );

  Future<void> setTheme(ThemePreference theme) => save(
    AppSettingsCompanion(themePreference: Value<ThemePreference>(theme)),
  );

  /// Blank text is stored as null, so the card shows its placeholder.
  Future<void> setProfile({required String name, required String email}) {
    String? clean(String v) => v.trim().isEmpty ? null : v.trim();
    return save(
      AppSettingsCompanion(
        profileName: Value<String?>(clean(name)),
        profileEmail: Value<String?>(clean(email)),
      ),
    );
  }

  /// [minutes] after local midnight; 1200 = 8:00 PM.
  Future<void> setReminder({required bool enabled, int? minutes}) => save(
    AppSettingsCompanion(
      reminderEnabled: Value<bool>(enabled),
      reminderMinutes: Value<int>.absentIfNull(minutes),
    ),
  );

  /// Fields left null keep their value.
  Future<void> setAppLock({
    bool? enabled,
    int? lockAfterSeconds,
    bool? biometric,
  }) => save(
    AppSettingsCompanion(
      appLockEnabled: Value<bool>.absentIfNull(enabled),
      lockAfterSeconds: Value<int>.absentIfNull(lockAfterSeconds),
      biometricUnlock: Value<bool>.absentIfNull(biometric),
    ),
  );

  Future<void> setAutoBackup(bool enabled) =>
      save(AppSettingsCompanion(autoBackup: Value<bool>(enabled)));

  Future<void> setLastBackupAt(DateTime at) =>
      save(AppSettingsCompanion(lastBackupAt: Value<DateTime?>(at)));

  Future<void> completeOnboarding() =>
      save(const AppSettingsCompanion(onboardingComplete: Value<bool>(true)));
}
