
// import 'dart:convert';

// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:scoring_game/helpers/api_request.dart';
// import 'package:scoring_game/model/Group/group_model.dart';
// import 'package:scoring_game/utils.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class Campaign_Solo_Provider extends ChangeNotifier {
//   late SharedPreferences _prefs;
//   String _token = ApiConstants.basetoken;
//   late Campaign _campaign;

//   Campaign_Solo_Provider({required SharedPreferences prefs}) {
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

//   Campaign get campaign => _campaign;

//   List<Campaign_Solo> _solo_campaign = [];

//   List<Campaign_Solo> get solo_campaign => _solo_campaign;

//   final String apiUrl = '${ApiConstants.baseUrl}/api/campaign/1';

//   Future<void> fetchSoloCampaign() async {
//     try {
//       final response = await http.get(
//         Uri.parse(apiUrl),
//         headers: APIRequest.defaultHeaders,
//       );
//       final jsonData = json.decode(response.body);

//       final campaignData = jsonData['campaign'];
//       final List<dynamic> groupsData = jsonData['groups'];

//       _campaign = Campaign.fromJson(campaignData);
//       _solo_campaign =
//           groupsData.map((data) => Campaign_Solo.fromJson(data)).toList();

//       notifyListeners();
//     } catch (error) {
//       print('Error fetching groups: $error');
//     }
//   }
// }
