import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../core/util/app_strings.dart';

abstract class AuthenticationLocalDataSource {
  // Future<void> saveMobile({required String mobile});

  Future<void> saveToken({required String token});
  Future<void> saveApiSecret({required String apiSecret});
  Future<void> saveApiKey({required String apiKey});

  Future<String?> getToken();
  Future<String?> getUserData();
  Future<bool?> isAgent();
  Future<bool?> isAdmin();

  Future<String?> getApiSecret();
  Future<String?> getApiKey();
}

class AuthenticationLocalDataSourceImpl
    implements AuthenticationLocalDataSource {
  @override
  Future<void> saveToken({required String token}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setString(AppStrings.tokenKey, token);
  }

  @override
  Future<void> saveApiSecret({required String apiSecret}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppStrings.apiSecret, apiSecret);
  }

  //apiKey
  @override
  Future<void> saveApiKey({required String apiKey}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppStrings.apiKey, apiKey);
  }

  @override
  Future<String?> getToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(AppStrings.tokenKey);
  }

  @override
  Future<String?> getUserData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('userName');
  }

  @override
  Future<bool?> isAgent() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isAgent');
  }

  @override
  Future<bool?> isAdmin() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isAdmin');
  }

  // apiKey
  @override
  Future<String?> getApiKey() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(AppStrings.apiKey);
  }

  //apiSecret
  @override
  Future<String?> getApiSecret() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(AppStrings.apiSecret);
  }
}
