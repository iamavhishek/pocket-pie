import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Keeps the app-lock PIN in the platform keystore (Keychain / Android
/// Keystore), never in the database or backups.
abstract interface class PinStore {
  Future<bool> hasPin();

  Future<bool> verify(String pin);

  Future<void> save(String pin);

  Future<void> clear();
}

/// [PinStore] backed by flutter_secure_storage.
class SecurePinStore implements PinStore {
  SecurePinStore([FlutterSecureStorage? storage])
    : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  static const String _key = 'app_lock_pin';

  @override
  Future<bool> hasPin() async => (await _storage.read(key: _key)) != null;

  @override
  Future<bool> verify(String pin) async =>
      (await _storage.read(key: _key)) == pin;

  @override
  Future<void> save(String pin) => _storage.write(key: _key, value: pin);

  @override
  Future<void> clear() => _storage.delete(key: _key);
}
