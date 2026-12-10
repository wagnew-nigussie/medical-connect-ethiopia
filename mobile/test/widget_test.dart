// ignore_for_file: prefer_const_constructors

import 'package:flutter_test/flutter_test.dart';
import 'package:medical_connect_ethiopia/core/constants/app_constants.dart';
import 'package:medical_connect_ethiopia/core/constants/endpoints.dart';

void main() {
  group('App Constants', () {
    test('AppConstants should have correct values', () {
      expect(AppConstants.appName, 'Medical Connect Ethiopia');
      expect(AppConstants.baseUrl, contains('api/v1'));
    });

    test('StorageKeys should have all required keys', () {
      expect(StorageKeys.accessToken, 'access_token');
      expect(StorageKeys.refreshToken, 'refresh_token');
      expect(StorageKeys.userRole, 'user_role');
      expect(StorageKeys.userPhone, 'user_phone');
      expect(StorageKeys.userId, 'user_id');
      expect(StorageKeys.isLoggedIn, 'is_logged_in');
      expect(StorageKeys.onboardingComplete, 'onboarding_complete');
    });
  });

  group('Endpoints', () {
    test('Endpoints should build correct URLs', () {
      expect(Endpoints.register, contains('/auth/register'));
      expect(Endpoints.login, contains('/auth/login'));
      expect(Endpoints.me, contains('/auth/me'));
      expect(Endpoints.facilities, contains('/facilities'));
      expect(Endpoints.doctors, contains('/doctors'));
      expect(Endpoints.appointments, contains('/appointments'));
    });
  });
}