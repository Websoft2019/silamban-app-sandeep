import 'package:shared_preferences/shared_preferences.dart';

class APIRequest {
 static String baseURL = "http://app.silambammalaysia.org/api";
 //static String baseURL = "http://192.168.1.75:8000/api";
  static Map<String, String> defaultHeaders = {
    "Content-Type": "application/json",
  };
  static Future<void> setAuthToken(String token) async {
    defaultHeaders.addAll({"Authorization": "Bearer $token"});
    await SharedPreferences.getInstance()
        .then((pref) => pref.setString("AUTH_TOKEN", token));
    print("Auth token set to: $token");
  }
}
