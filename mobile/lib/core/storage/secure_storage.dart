import '../constants/app_constants.dart';

class SecureStorage {
  static final Map<String, String> _store = {};

  static Future<void> saveTokens(String accessToken, String refreshToken) async {
    _store[StorageKeys.accessToken] = accessToken;
    _store[StorageKeys.refreshToken] = refreshToken;
    _store[StorageKeys.isLoggedIn] = 'true';
  }

  static Future<String?> getAccessToken() async =>
      _store[StorageKeys.accessToken];

  static Future<String?> getRefreshToken() async =>
      _store[StorageKeys.refreshToken];

  static Future<void> saveUserInfo({
    required String userId,
    required String role,
    required String phone,
  }) async {
    _store[StorageKeys.userId] = userId;
    _store[StorageKeys.userRole] = role;
    _store[StorageKeys.userPhone] = phone;
  }

  static Future<String?> getUserId() async => _store[StorageKeys.userId];
  static Future<String?> getUserRole() async => _store[StorageKeys.userRole];
  static Future<String?> getUserPhone() async => _store[StorageKeys.userPhone];

  static Future<bool> isLoggedIn() async =>
      _store[StorageKeys.isLoggedIn] == 'true';

  static Future<void> setOnboardingComplete() async {
    _store[StorageKeys.onboardingComplete] = 'true';
  }

  static Future<bool> isOnboardingComplete() async =>
      _store[StorageKeys.onboardingComplete] == 'true';

  static Future<void> clearAll() async => _store.clear();

  static Future<void> clearTokens() async {
    _store.remove(StorageKeys.accessToken);
    _store.remove(StorageKeys.refreshToken);
    _store.remove(StorageKeys.isLoggedIn);
  }
}
