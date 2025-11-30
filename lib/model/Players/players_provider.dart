// import 'dart:convert';

// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:scoring_game/model/Players/players_model.dart';
// import 'package:scoring_game/utils.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// import '../All_Campaign/all_campaign_model.dart';

// class PlayerProvider extends ChangeNotifier {
//   late SharedPreferences _prefs;
//   String _token = ApiConstants.basetoken;
//   Player? _player;
//   Campaign? _campaign;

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
//   Player? get player => _player;
//   Campaign? get campaign => _campaign;

//   final String playerUrl = '${ApiConstants.baseUrl}/api/players/9';
//   final String campaignUrl = '${ApiConstants.baseUrl}/api/campaign/1';

//   Future<void> fetchPlayers() async {
//     try {
//       await _initPrefs();
//       final playerResponse = await http.get(
//         Uri.parse(playerUrl),
//         headers: {
//           'Content-Type': 'application/json',
//           'Accept': 'application/json',
//           'Authorization': 'Bearer $token',
//         },
//       );
//       final playerJsonData = json.decode(playerResponse.body);

//       _player = Player.fromJson(playerJsonData);

//       final campaignResponse = await http.get(
//         Uri.parse(campaignUrl),
//         headers: {
//           'Content-Type': 'application/json',
//           'Accept': 'application/json',
//           'Authorization': 'Bearer $token',
//         },
//       );
//       final campaignJsonData = json.decode(campaignResponse.body);

//       _campaign = Campaign.fromJson(campaignJsonData);

//       notifyListeners();
//     } catch (error) {
//       print('Error fetching data: $error');
//     }
//   }
// }

// // import 'dart:convert';
// // import 'package:flutter/material.dart';
// // import 'package:http/http.dart' as http;
// // import 'package:scoring_game/model/Players/players_model.dart';
// // import 'package:scoring_game/utils.dart';
// // import 'package:shared_preferences/shared_preferences.dart';

// // class PlayerProvider extends ChangeNotifier {
// //   String _token = ApiConstants.basetoken;

// //   PlayerProvider();

// //   Future<void> _initPrefs() async {
// //     SharedPreferences _prefs = await SharedPreferences.getInstance();
// //     _token = _prefs.getString('token') ?? '';
// //   }

// //   // Future<void> _saveToken(String token) async {
// //   //   _token = token;
// //   //   SharedPreferences _prefs = await SharedPreferences.getInstance();
// //   //   await _prefs.setString('token', token);
// //   // }

// //   String get token => _token;

// //   List<Player>? _player;
// //   Campaign? _campaign;

// //   List<Player>? get player => _player;
// //   Campaign? get campaign => _campaign;

// //   final String playerUrl = '${ApiConstants.baseUrl}/api/players/1';
// //   final String campaignUrl = '${ApiConstants.baseUrl}/api/campaign/1';

// //   Future<void> fetchPlayers() async {
// //     SharedPreferences prefs = await SharedPreferences.getInstance();
// //     var tok = prefs.getString('token') ?? '';
// //     try {
// //       final playerResponse = await http.get(
// //         Uri.parse(playerUrl),
// //         headers: {
// //           'Content-Type': 'application/json',
// //           'Accept': 'application/json',
// //           'Authorization': 'Bearer $tok',
// //         },
// //       );
// //       final playerJsonData = json.decode(playerResponse.body);
// //       List<Map<String, dynamic>> data = playerJsonData["data"];

// //       _player = data.map((e) => Player.fromJson(e)).toList();
// //       notifyListeners();

// //       final campaignResponse = await http.get(
// //         Uri.parse(campaignUrl),
// //         headers: {
// //           'Content-Type': 'application/json',
// //           'Accept': 'application/json',
// //           'Authorization': 'Bearer $token',
// //         },
// //       );
// //       final campaignJsonData = json.decode(campaignResponse.body);

// //       _campaign = Campaign.fromJson(campaignJsonData);

// //       notifyListeners();
// //     } catch (error) {
// //       print('Error fetching data: $error');
// //     }
// //   }
// // }
