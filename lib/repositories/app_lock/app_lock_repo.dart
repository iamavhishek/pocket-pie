import 'package:expense_manager_final/repositories/app_lock/app_lock_models.dart';

/// App lock: PIN (in the keystore), biometrics and the settings for both.
abstract interface class AppLockRepo {
  Future<AppLockConfig> fetchConfig();

  /// Turns lock on with [pin].
  Future<void> enable(String pin);

  /// Turns lock off and forgets the PIN.
  Future<void> disable();

  Future<void> changePin(String pin);

  Future<bool> verifyPin(String pin);

  Future<void> setBiometric(bool enabled);

  Future<void> setLockAfter(int seconds);

  /// Shows the system Face ID / fingerprint prompt. True if passed.
  Future<bool> authenticateBiometric();
}
