import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class APIRequest {
  static const String baseURL = "http://app.silambammalaysia.org/api";
  // static const String baseURL = "http://192.168.1.75:8000/api";

  static final http.Client client = http.Client();

  static Map<String, String> defaultHeaders = {
    "Content-Type": "application/json",
  };

  static Uri uri(String path) {
    if (path.startsWith("http")) {
      return Uri.parse(path);
    }
    final normalizedPath = path.startsWith("/") ? path : "/$path";
    return Uri.parse("$baseURL$normalizedPath");
  }

  static Future<http.Response> get(
    String path, {
    Map<String, String>? headers,
  }) {
    return client.get(
      uri(path),
      headers: {...defaultHeaders, ...?headers},
    );
  }

  static Future<http.Response> post(
    String path, {
    Map<String, String>? headers,
    Object? body,
  }) {
    return client.post(
      uri(path),
      headers: {...defaultHeaders, ...?headers},
      body: body,
    );
  }

  static Future<void> setAuthToken(String token) async {
    defaultHeaders.addAll({"Authorization": "Bearer $token"});
    await SharedPreferences.getInstance()
        .then((pref) => pref.setString("AUTH_TOKEN", token));
  }
}
