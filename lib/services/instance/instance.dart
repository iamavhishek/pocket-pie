import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/files/file_service.dart';
import 'package:expense_manager_final/services/lock/biometric_auth.dart';
import 'package:expense_manager_final/services/lock/pin_store.dart';
import 'package:expense_manager_final/services/notifications/reminder_service.dart';

/// Everything the app sets up once at startup: database now, and later
/// other services (router, preferences, notifications…). Built by
/// `makeInstance()` in `instances.dart` and handed to `main`.
class Instance {
  const Instance({
    required this.db,
    required this.pinStore,
    required this.biometrics,
    required this.files,
    required this.reminders,
  });

  /// The local database, already open.
  final AppDatabase db;

  /// App-lock PIN, in the platform keystore.
  final PinStore pinStore;

  /// Face ID / fingerprint.
  final BiometricAuth biometrics;

  /// Backup folder, share sheet, file picker.
  final FileService files;

  /// Daily reminder notification.
  final ReminderService reminders;
}
