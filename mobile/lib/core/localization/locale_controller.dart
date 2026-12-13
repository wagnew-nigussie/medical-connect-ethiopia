import 'dart:ui';

import 'package:get/get.dart';

import '../storage/secure_storage.dart';

/// Holds the user-selected app locale (English/Amharic), persisted in
/// secure storage so it survives restarts.
class LocaleController extends GetxController {
  final Rx<Locale> locale = const Locale('en').obs;

  Future<void> load() async {
    final code = await SecureStorage.getLocaleCode();
    if (code != null && (code == 'en' || code == 'am')) {
      locale.value = Locale(code);
    }
  }

  Future<void> setLocale(String code) async {
    locale.value = Locale(code);
    await SecureStorage.saveLocaleCode(code);
    Get.updateLocale(Locale(code));
  }

  String get languageName => locale.value.languageCode == 'am' ? 'አማርኛ' : 'English';
}
