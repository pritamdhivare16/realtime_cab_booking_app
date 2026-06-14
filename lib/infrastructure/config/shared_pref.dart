import 'package:shared_preferences/shared_preferences.dart';

Future<int?> getUserId() async {
  SharedPreferences preferences = await SharedPreferences.getInstance();
  return preferences.getInt("UserId");
}

// TO SAVE USER ID VALUE
Future<bool> saveUserId(int userId) async {
  SharedPreferences preferences = await SharedPreferences.getInstance();
  return await preferences.setInt("UserId", userId);
}

// TO REMOVE USER ID VALUE
Future<bool> removeUserId() async {
  SharedPreferences preferences = await SharedPreferences.getInstance();
  return await preferences.remove("UserId");
}

// TO GET USER TOKEN BOOL VALUE
Future<String> getUserToken() async {
  SharedPreferences preferences = await SharedPreferences.getInstance();
  return preferences.getString("token") ?? '';
}

// TO SAVE USER TOKEN BOOL VALUE
Future<bool> saveUserToken(String isUser) async {
  SharedPreferences preferences = await SharedPreferences.getInstance();
  return await preferences.setString("token", isUser);
}

// TO REMOVE USER TOKEN BOOL VALUE
Future<bool> removeUserToken() async {
  SharedPreferences preferences = await SharedPreferences.getInstance();
  return await preferences.remove("token");
}

// TO GET USER NAME BOOL VALUE
Future<String> getUserName() async {
  SharedPreferences preferences = await SharedPreferences.getInstance();
  return preferences.getString("UserName") ?? '';
}

// TO SAVE USER NAME BOOL VALUE
Future<bool> saveUserName(String isUser) async {
  SharedPreferences preferences = await SharedPreferences.getInstance();
  return await preferences.setString("UserName", isUser);
}

// TO REMOVE USER NAME BOOL VALUE
Future<bool> removeUserName() async {
  SharedPreferences preferences = await SharedPreferences.getInstance();
  return await preferences.remove("UserName");
}

// TO GET LOCALIZATION STRING VALUE
Future<String> getLocalization() async {
  SharedPreferences preferences = await SharedPreferences.getInstance();
  return preferences.getString("Localization") ?? '1';
}

Future<String> getLocalization2() async {
  SharedPreferences preferences = await SharedPreferences.getInstance();
  return preferences.getString("Localization") ?? '0';
}

// TO SAVE LOCALIZATION STRING VALUE
Future<bool> saveLocalization(String lngCode) async {
  SharedPreferences preferences = await SharedPreferences.getInstance();
  return await preferences.setString("Localization", lngCode);
}

// TO REMOVE LOCALIZATION STRING VALUE
Future<bool> removeLocalization() async {
  SharedPreferences preferences = await SharedPreferences.getInstance();
  return await preferences.remove("Localization");
}

Future<String> getFirebaseToken() async {
  SharedPreferences preferences = await SharedPreferences.getInstance();
  return preferences.getString("firebaseID") ?? "";
}

Future<bool> saveFirebaseToken(String name) async {
  SharedPreferences preferences = await SharedPreferences.getInstance();
  return await preferences.setString("firebaseID", name);
}

///language translations
// TO SAVE SELECTED LOCALE CODE
Future<bool> saveSelectedLocale(String localeCode) async {
  SharedPreferences preferences = await SharedPreferences.getInstance();
  print("🔒 Saving selected locale: $localeCode");
  return await preferences.setString("SelectedLocale", localeCode);
}

// TO GET SELECTED LOCALE CODE
Future<String> getSelectedLocale() async {
  SharedPreferences preferences = await SharedPreferences.getInstance();
  return preferences.getString("SelectedLocale") ?? 'en'; // fallback to English
}

// TO REMOVE SELECTED LOCALE CODE
Future<bool> removeSelectedLocale() async {
  SharedPreferences preferences = await SharedPreferences.getInstance();
  return await preferences.remove("SelectedLocale");
}

Future<bool> saveSelectedLanguageId(int id) async {
  SharedPreferences preferences = await SharedPreferences.getInstance();
  return await preferences.setInt("SelectedLanguageId", id);
}

Future<int> getSelectedLanguageId() async {
  String locale = await getSelectedLocale();
  print("🌐 Current locale: $locale");

  switch (locale) {
    case 'en': // English
      return 1;
    case 'hi': // Hindi
      return 2;
    case 'mr': // Marathi
      return 3;
    // case 'gu': // Gujarati
    //   return 4;
    default: // fallback
      return 1;
  }
}

// ✅ Save selected location with type and details
// Save the location type, details, and city
Future<void> saveSelectedLocation(
  String type,
  String details,
  String city,
  String? country,
  double lat,
  double lng,
) async {
  final prefs = await SharedPreferences.getInstance();

  // Ensure country is not null
  country = country ?? "Unknown Country";

  print(
    "Save Type Details $details, city: $city, type: $type, country: $country, lat: $lat, lng: $lng",
  );

  await prefs.setString('location_country', country);
  await prefs.setString('location_type', type);
  await prefs.setString('location_details', details);
  await prefs.setString('location_city', city);
  await prefs.setDouble('location_lat', lat);
  await prefs.setDouble('location_lng', lng);
}

// Retrieve the last selected location with city
Future<Map<String, dynamic>> getLastSelectedLocation() async {
  final prefs = await SharedPreferences.getInstance();

  String? type = prefs.getString('location_type');
  String? details = prefs.getString('location_details');
  String? city = prefs.getString('location_city');
  String? country = prefs.getString('location_country') ?? "Unknown Country";

  double? lat = prefs.getDouble('location_lat');
  double? lng = prefs.getDouble('location_lng');

  print(
    "Get Type Details $details, city: $city, type: $type, country: $country, lat: $lat, lng: $lng",
  );

  return {
    'type': type,
    'details': details,
    'city': city,
    'country': country,
    'lat': lat,
    'lng': lng,
  };
}

Future<void> deleteLastSelectedLocation() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove('location_type');
  await prefs.remove('location_details');
  await prefs.remove('location_city');
  await prefs.remove('location_country');
  await prefs.remove('location_lat');
  await prefs.remove('location_lng');
  print("Deleted last selected location.");
}

Future<void> saveLanguageToPrefs(String lang) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('selected_language', lang);
}

Future<String?> getLanguageFromPrefs() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('selected_language');
}
