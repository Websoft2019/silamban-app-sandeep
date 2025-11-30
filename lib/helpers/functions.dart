import "dart:convert";

import "package:http/http.dart" as http;
import "package:scoring_game/helpers/api_request.dart";

Future<Map<String, dynamic>> fetchSoloCampaign(String campaignId) async {
  try {
    final response = await http.get(
      Uri.parse("${APIRequest.baseURL}/campaign/$campaignId"),
      headers: APIRequest.defaultHeaders,
    );
    final jsonData = jsonDecode(response.body);
    return jsonData as Map<String, dynamic>;
  } catch (error) {
    throw Exception('Error fetching campaign: $error');
  }
}

Future<Map<String, dynamic>> fetchPlayers(String groupId) async {
  try {
    final playerResponse = await http.get(
      Uri.parse("${APIRequest.baseURL}/players/$groupId"),
      headers: APIRequest.defaultHeaders,
    );
    return json.decode(playerResponse.body);

    // final campaignResponse = await http.get(
    //   Uri.parse(campaignUrl),
    //   headers: {
    //     'Content-Type': 'application/json',
    //     'Accept': 'application/json',
    //     'Authorization': 'Bearer $token',
    //   },
    // );
    // final campaignJsonData = json.decode(campaignResponse.body);
    // _campaign = Campaign.fromJson(campaignJsonData);
    // notifyListeners();
  } catch (error) {
    throw Exception('Error fetching players: $error');
  }
}
