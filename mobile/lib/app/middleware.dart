import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../core/storage/secure_storage.dart';
import 'routes.dart';

/// Route guard placeholder for role/session-aware navigation.
///
/// The splash screen currently performs session routing; this middleware can be
/// attached to protected routes as the app grows.
class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    // Synchronous redirect is not possible with async secure storage.
    // Session checks are handled in SplashView.
    return null;
  }

  static Future<bool> hasSession() async {
    final token = await SecureStorage.getAccessToken();
    return token != null && token.isNotEmpty;
  }

  static String homeForRole(String? role) {
    switch (role) {
      case 'doctor':
        return Routes.doctorDashboard;
      case 'facility_admin':
        return Routes.facilityAdminDashboard;
      case 'sysadmin':
        return Routes.sysadminDashboard;
      case 'patient':
      default:
        return Routes.home;
    }
  }
}
