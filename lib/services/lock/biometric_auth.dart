import 'package:local_auth/local_auth.dart';

/// Face ID / fingerprint.
abstract interface class BiometricAuth {
  /// True when the device has biometrics the app can use.
  Future<bool> isAvailable();

  /// "Face ID", "Fingerprint" or "Biometrics", for labels.
  Future<String> label();

  /// Shows the system prompt. True when the user passed.
  Future<bool> authenticate(String reason);
}

/// [BiometricAuth] backed by local_auth.
class LocalBiometricAuth implements BiometricAuth {
  LocalBiometricAuth([LocalAuthentication? auth])
    : _auth = auth ?? LocalAuthentication();

  final LocalAuthentication _auth;

  @override
  Future<bool> isAvailable() async {
    try {
      return await _auth.canCheckBiometrics &&
          (await _auth.getAvailableBiometrics()).isNotEmpty;
    } on Object {
      return false;
    }
  }

  @override
  Future<String> label() async {
    try {
      final List<BiometricType> types = await _auth.getAvailableBiometrics();
      if (types.contains(BiometricType.face)) return 'Face ID';
      if (types.contains(BiometricType.fingerprint)) return 'Fingerprint';
    } on Object {
      // Fall through to the generic label.
    }
    return 'Biometrics';
  }

  @override
  Future<bool> authenticate(String reason) async {
    try {
      return await _auth.authenticate(
        localizedReason: reason,
        biometricOnly: true,
      );
    } on Object {
      return false;
    }
  }
}
