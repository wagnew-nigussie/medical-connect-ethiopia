import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/theme/app_theme.dart';
import 'routes.dart';
import '../modules/auth/bindings/auth_binding.dart';
import '../core/network/dio_client.dart';

class MedicalConnectApp extends StatelessWidget {
  const MedicalConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize Dio client
    DioClient().initialize();

    return GetMaterialApp(
      title: 'Medical Connect Ethiopia',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      initialRoute: Routes.splash,
      getPages: Routes.pages,
      initialBinding: AuthBinding(),
      defaultTransition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}