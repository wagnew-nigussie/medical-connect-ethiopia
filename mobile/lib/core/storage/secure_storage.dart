import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../constants/app_constants.dart';

class SecureStorage {
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
    lOptions: LinuxOptions(),
    wOptions: WindowsOptions(),
  );

  static Future<void> saveTokens(String accessToken, String refreshToken) async {
    await Future.wait([
      _storage.write(key: StorageKeys.accessToken, value: accessToken),
      _storage.write(key: StorageKeys.refreshToken, value: refreshToken),
      _storage.write(key: StorageKeys.isLoggedIn, value: 'true'),
    ]);
  }

  static Future<String?> getAccessToken() async {
    return await _storage.read(key: StorageKeys.accessToken);
  }

  static Future<String?> getRefreshToken() async {
    return await _storage.read(key: StorageKeys.refreshToken);
  }

  static Future<void> saveUserInfo({
    required String userId,
    required String role,
    required String phone,
  }) async {
    await Future.wait([
      _storage.write(key: StorageKeys.userId, value: userId),
      _storage.write(key: StorageKeys.userRole, value: role),
      _storage.write(key: StorageKeys.userPhone, value: phone),
    ]);
  }

  static Future<String?> getUserId() async {
    return await _storage.read(key: StorageKeys.userId);
  }

  static Future<String?> getUserRole() async {
    return await _storage.read(key: StorageKeys.userRole);
  }

  static Future<String?> getUserPhone() async {
    return await _storage.read(key: StorageKeys.userPhone);
  }

  static Future<bool> isLoggedIn() async {
    final value = await _storage.read(key: StorageKeys.isLoggedIn);
    return value == 'true';
  }

  static Future<void> setOnboardingComplete() async {
    await _storage.write(key: StorageKeys.onboardingComplete, value: 'true');
  }

  static Future<bool> isOnboardingComplete() async {
    final value = await _storage.read(key: StorageKeys.onboardingComplete);
    return value == 'true';
  }

  static Future<void> clearAll() async {
    await _storage.deleteAll();
  }

  static Future<void> clearTokens() async {
    await Future.wait([
      _storage.delete(key: StorageKeys.accessToken),
      _storage.delete(key: StorageKeys.refreshToken),
      _storage.delete(key: StorageKeys.isLoggedIn),
    ]);
  }
}