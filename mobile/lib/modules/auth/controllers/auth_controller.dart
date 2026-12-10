import 'package:get/get.dart';
import '../../../../data/repositories/auth_repository.dart';
import '../../../core/storage/secure_storage.dart';
import '../../../data/models/user.dart';

class AuthController extends GetxController {
  final AuthRepository _authRepository;
  
  AuthController(this._authRepository);

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final Rx<User?> currentUser = Rx<User?>(null);
  final RxBool isLoggedIn = false.obs;

  @override
  void onInit() {
    super.onInit();
    _checkAuthStatus();
  }

  Future<void> _checkAuthStatus() async {
    final loggedIn = await SecureStorage.isLoggedIn();
    isLoggedIn.value = loggedIn;
    if (loggedIn) {
      await getProfile();
    }
  }

  Future<bool> register({
    required String phone,
    required String password,
    required String firstName,
    required String lastName,
    String? email,
  }) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _authRepository.register(
        phone: phone,
        password: password,
        firstName: firstName,
        lastName: lastName,
        email: email,
      );

      if (response.success && response.data != null) {
        await SecureStorage.saveTokens(
          response.data!.accessToken,
          response.data!.refreshToken,
        );
        await SecureStorage.saveUserInfo(
          userId: response.data!.user.id,
          role: response.data!.user.role,
          phone: response.data!.user.phone,
        );
        currentUser.value = response.data!.user;
        isLoggedIn.value = true;
        isLoading.value = false;
        return true;
      } else {
        errorMessage.value = response.message ?? 'Registration failed';
        isLoading.value = false;
        return false;
      }
    } catch (e) {
      errorMessage.value = e.toString();
      isLoading.value = false;
      return false;
    }
  }

  Future<bool> login({
    required String identifier,
    required String password,
  }) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _authRepository.login(
        identifier: identifier,
        password: password,
      );

      if (response.success && response.data != null) {
        await SecureStorage.saveTokens(
          response.data!.accessToken,
          response.data!.refreshToken,
        );
        await SecureStorage.saveUserInfo(
          userId: response.data!.user.id,
          role: response.data!.user.role,
          phone: response.data!.user.phone,
        );
        currentUser.value = response.data!.user;
        isLoggedIn.value = true;
        isLoading.value = false;
        return true;
      } else {
        errorMessage.value = response.message ?? 'Login failed';
        isLoading.value = false;
        return false;
      }
    } catch (e) {
      errorMessage.value = e.toString();
      isLoading.value = false;
      return false;
    }
  }

  Future<void> logout() async {
    isLoading.value = true;
    try {
      final refreshToken = await SecureStorage.getRefreshToken();
      if (refreshToken != null) {
        await _authRepository.logout(refreshToken);
      }
    } catch (e) {
      // Ignore logout errors
    } finally {
      await SecureStorage.clearAll();
      currentUser.value = null;
      isLoggedIn.value = false;
      isLoading.value = false;
      Get.offAllNamed('/login');
    }
  }

  Future<bool> getProfile() async {
    try {
      final response = await _authRepository.getProfile();
      if (response.success && response.data != null) {
        currentUser.value = response.data;
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> updateProfile({
    String? firstName,
    String? lastName,
    String? email,
    String? dateOfBirth,
    String? gender,
  }) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _authRepository.updateProfile(
        firstName: firstName,
        lastName: lastName,
        email: email,
        dateOfBirth: dateOfBirth,
        gender: gender,
      );

      if (response.success && response.data != null) {
        currentUser.value = response.data;
        isLoading.value = false;
        return true;
      } else {
        errorMessage.value = response.message ?? 'Update failed';
        isLoading.value = false;
        return false;
      }
    } catch (e) {
      errorMessage.value = e.toString();
      isLoading.value = false;
      return false;
    }
  }

  Future<bool> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _authRepository.changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
      );

      if (response.success) {
        isLoading.value = false;
        return true;
      } else {
        errorMessage.value = response.message ?? 'Password change failed';
        isLoading.value = false;
        return false;
      }
    } catch (e) {
      errorMessage.value = e.toString();
      isLoading.value = false;
      return false;
    }
  }

  Future<bool> forgotPassword(String identifier) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _authRepository.forgotPassword(identifier);
      isLoading.value = false;
      return response.success;
    } catch (e) {
      errorMessage.value = e.toString();
      isLoading.value = false;
      return false;
    }
  }

  Future<bool> resetPassword({
    required String identifier,
    required String code,
    required String newPassword,
  }) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _authRepository.resetPassword(
        identifier: identifier,
        code: code,
        newPassword: newPassword,
      );

      if (response.success) {
        isLoading.value = false;
        return true;
      } else {
        errorMessage.value = response.message ?? 'Password reset failed';
        isLoading.value = false;
        return false;
      }
    } catch (e) {
      errorMessage.value = e.toString();
      isLoading.value = false;
      return false;
    }
  }

  void clearError() {
    errorMessage.value = '';
  }
}