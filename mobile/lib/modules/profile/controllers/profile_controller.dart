import 'package:get/get.dart';
import '../../../../data/repositories/profile_repository.dart';
import '../../../data/models/user.dart';

class ProfileController extends GetxController {
  final ProfileRepository _profileRepository;

  ProfileController(this._profileRepository);

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final Rx<User?> userProfile = Rx<User?>(null);

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  Future<void> loadProfile() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _profileRepository.getProfile();
      if (response.success && response.data != null) {
        userProfile.value = response.data;
      } else {
        errorMessage.value = response.message ?? 'Failed to load profile';
      }
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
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
      final response = await _profileRepository.updateProfile(
        firstName: firstName,
        lastName: lastName,
        email: email,
        dateOfBirth: dateOfBirth,
        gender: gender,
      );

      if (response.success && response.data != null) {
        userProfile.value = response.data;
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
      final response = await _profileRepository.changePassword(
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

  void clearError() {
    errorMessage.value = '';
  }
}