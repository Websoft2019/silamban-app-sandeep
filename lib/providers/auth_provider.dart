import 'package:flutter/material.dart';
import 'package:scoring_game/models/user.dart';
import 'package:scoring_game/view/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  User? _session;
  bool get hasSession => _session != null;

  set session(User sess) {
    _session = sess;
    print("Set user session to: ${sess.email}");
    notifyListeners();
  }

  User? get userSession => _session;

  void logout(BuildContext context) async {
    _session = null;
    await SharedPreferences.getInstance()
        .then((value) => value.setString("AUTH_TOKEN", ""));
    Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (context) => const LoginPage(),
        ),
        (route) => false);
  }
}
