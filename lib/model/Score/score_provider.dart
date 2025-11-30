
// import 'dart:convert';

// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:scoring_game/model/Players/players_model.dart';
// import 'package:scoring_game/utils.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class PlayerProvider extends ChangeNotifier {
//   late SharedPreferences _prefs;
//   String _token = ApiConstants.basetoken;

//   PlayerProvider({required SharedPreferences prefs}) {
//     _initPrefs();
//   }

//   Future<void> _initPrefs() async {
//     _prefs = await SharedPreferences.getInstance();
//     _token = _prefs.getString('token') ?? '';
//   }

//   Future<void> _saveToken(String token) async {
//     _token = token;
//     await _prefs.setString('token', token);
//   }

//   String get token => _token;

//   List<Player> _players = [];

//   List<Player> get players => _players;

//   final String apiUrl = '${ApiConstants.baseUrl}/api/players';

//   Future<void> fetchPlayers() async {
//     try {
//       final response = await http.get(
//         Uri.parse(apiUrl),
//         headers: {
//           'Content-Type': 'application/json',
//           'Accept': 'application/json',
//           'Authorization': 'Bearer $token',
//         },
//       );
//       final jsonData = json.decode(response.body);

//       final List<dynamic> playerData = jsonData['data'];
//       _players = playerData.map((data) => Player.fromJson(data)).toList();

//       notifyListeners();
//     } catch (error) {
//       print('Error fetching players: $error');
//     }
//   }
// }


