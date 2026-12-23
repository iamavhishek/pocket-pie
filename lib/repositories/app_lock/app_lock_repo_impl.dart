import 'package:expense_manager_final/repositories/app_lock/app_lock_models.dart';
import 'package:expense_manager_final/repositories/app_lock/app_lock_repo.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/lock/biometric_auth.dart';
import 'package:expense_manager_final/services/lock/pin_store.dart';

/// [AppLockRepo] backed by the settings row, the keystore and local_auth.
class AppLockRepoImpl implements AppLockRepo {
  AppLockRepoImpl(
    this._db, {
    required this._pinStore,
    required this._biometrics,
  });

  final AppDatabase _db;
  final PinStore _pinStore;
  final BiometricAuth _biometrics;

  @override
  Future<AppLockConfig> fetchConfig() async {
    final SettingsEntry s = await _db.settingsDao.get();
    final bool available = await _biometrics.isAvailable();
    // Lock without a PIN would be unopenable; treat it as off.
    final bool enabled = s.appLockEnabled && await _pinStore.hasPin();
    return AppLockConfig(
      enabled: enabled,
      biometric: enabled && available && s.biometricUnlock,
      lockAfterSeconds: s.lockAfterSeconds,
      biometricAvailable: available,
      biometricLabel: available ? await _biometrics.label() : 'Biometrics',
    );
  }

  @override
  Future<void> enable(String pin) async {
    await _pinStore.save(pin);
    await _db.settingsDao.setAppLock(
      enabled: true,
      biometric: await _biometrics.isAvailable(),
    );
  }

  @override
  Future<void> disable() async {
    await _db.settingsDao.setAppLock(enabled: false, biometric: false);
    await _pinStore.clear();
  }

  @override
  Future<void> changePin(String pin) => _pinStore.save(pin);

  @override
  Future<bool> verifyPin(String pin) => _pinStore.verify(pin);

  @override
  Future<void> setBiometric(bool enabled) =>
      _db.settingsDao.setAppLock(biometric: enabled);

  @override
  Future<void> setLockAfter(int seconds) =>
      _db.settingsDao.setAppLock(lockAfterSeconds: seconds);

  @override
  Future<bool> authenticateBiometric() =>
      _biometrics.authenticate('Unlock Expense Manager');
}
