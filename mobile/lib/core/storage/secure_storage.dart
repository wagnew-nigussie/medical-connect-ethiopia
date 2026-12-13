import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../constants/app_constants.dart';

/// Persists auth tokens and session info in the platform keystore/
/// keychain (via flutter_secure_storage) so sessions survive app restarts.
class SecureStorage {
  static const FlutterSecureStorage _storage = FlutterSecureStorage();

  static Future<void> saveTokens(String accessToken, String refreshToken) async {
    await _storage.write(key: StorageKeys.accessToken, value: accessToken);
    await _storage.write(key: StorageKeys.refreshToken, value: refreshToken);
    await _storage.write(key: StorageKeys.isLoggedIn, value: 'true');
  }

  static Future<String?> getAccessToken() async =>
      _storage.read(key: StorageKeys.accessToken);

  static Future<String?> getRefreshToken() async =>
      _storage.read(key: StorageKeys.refreshToken);

  static Future<void> saveUserInfo({
    required String userId,
    required String role,
    required String phone,
  }) async {
    await _storage.write(key: StorageKeys.userId, value: userId);
    await _storage.write(key: StorageKeys.userRole, value: role);
    await _storage.write(key: StorageKeys.userPhone, value: phone);
  }

  static Future<String?> getUserId() async => _storage.read(key: StorageKeys.userId);
  static Future<String?> getUserRole() async => _storage.read(key: StorageKeys.userRole);
  static Future<String?> getUserPhone() async => _storage.read(key: StorageKeys.userPhone);

  static Future<bool> isLoggedIn() async =>
      await _storage.read(key: StorageKeys.isLoggedIn) == 'true';

  static Future<void> setOnboardingComplete() async {
    await _storage.write(key: StorageKeys.onboardingComplete, value: 'true');
  }

  static Future<bool> isOnboardingComplete() async =>
      await _storage.read(key: StorageKeys.onboardingComplete) == 'true';

  static Future<void> clearAll() async => _storage.deleteAll();

  static Future<void> saveLocaleCode(String code) async {
    await _storage.write(key: StorageKeys.localeCode, value: code);
  }

  static Future<String?> getLocaleCode() async =>
      _storage.read(key: StorageKeys.localeCode);

  static Future<void> clearTokens() async {
    await _storage.delete(key: StorageKeys.accessToken);
    await _storage.delete(key: StorageKeys.refreshToken);
    await _storage.delete(key: StorageKeys.isLoggedIn);
  }
}
