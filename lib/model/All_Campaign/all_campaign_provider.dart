import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:scoring_game/helpers/api_request.dart';
import 'package:scoring_game/model/All_Campaign/all_campaign_model.dart';
import 'package:scoring_game/utils.dart';

class CampaignProvider extends ChangeNotifier {
  CampaignProvider() {
    fetchCampaign();
  }
  List<Campaign> _campaign = [];

  List<Campaign> get campaign => _campaign;

  final String apiUrl = '${ApiConstants.baseUrl}/api/campaigns'; // baseurl
  // final String apiUrl = '${ApiConstants.baseUrl}/api/campaigns/1';

  Future<void> fetchCampaign() async {
    try {
      _campaign = [];
      notifyListeners();
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: APIRequest.defaultHeaders,
      );
      final jsonData = json.decode(response.body);

      final List<dynamic> CampaignData = jsonData['data'];
      _campaign = CampaignData.map((data) => Campaign.fromJson(data)).toList();

      notifyListeners();
    } catch (error) {
      print('Error fetching campaign: $error');
    }
  }
}
