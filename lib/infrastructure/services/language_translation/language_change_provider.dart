import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:realtime_cab_booking_app/infrastructure/config/shared_pref.dart';

class LanguageChangeProvider extends ChangeNotifier {
  Locale _currentLocale = const Locale('en');
  Map<String, String> languageSet = {};

  Locale get currentLocale => _currentLocale;

  LanguageChangeProvider() {
    _loadSavedLocale();
  }
  Future<void> changeLocale(String localeCode) async {
    _currentLocale = Locale(localeCode);
    Get.updateLocale(_currentLocale);

    // 🔥 Convert locale to ID
    int languageId;
    switch (localeCode) {
      case 'en':
        languageId = 1;
        break;
      case 'hi':
        languageId = 2;
        break;
      case 'mr':
        languageId = 3;
        break;
      // case 'gu':
      //   languageId = 4;
      //   break;
      default:
        languageId = 1;
    }

    // ✅ Save both
    await saveSelectedLocale(localeCode);
    await saveSelectedLanguageId(languageId);

    notifyListeners();
  }

  // Future<void> changeLocale(String localeCode) async {
  //   _currentLocale = Locale(localeCode);
  //   Get.updateLocale(_currentLocale);
  //   print('🔄 Locale changed to: $_currentLocale');

  //   notifyListeners();

  //   await saveSelectedLocale(localeCode); // Save via helper
  // }

  Future<void> _loadSavedLocale() async {
    final savedCode = await getSelectedLocale(); // Load via helper
    _currentLocale = Locale(savedCode);
    Get.updateLocale(_currentLocale);
    print('📥 Loaded saved locale: $_currentLocale');

    notifyListeners();
  }

  void updateLanguageSet(Map<String, String> newLanguageSet) {
    languageSet = newLanguageSet;
    print('🗣️ Updated language set: $languageSet');
    notifyListeners();
  }
}
