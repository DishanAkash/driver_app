import 'package:e_driver/settings/config.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferances {
  addString(key, value) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setString(key, value);
  }

  getString(key) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString(key);
  }

  getToken() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString(Config.token);
  }

  getUserName() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString(Config.userName);
  }

  Future<Uri> getApiBase() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return Uri.http(sharedPreferences.getString(Config.apiBase) ?? '', '/api/');
  }

  clear() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.clear();
  }
}
