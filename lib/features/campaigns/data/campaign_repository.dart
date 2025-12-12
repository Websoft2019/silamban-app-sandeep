import 'dart:convert';

import 'package:scoring_game/features/campaigns/data/datasources/campaign_remote_data_source.dart';
import 'package:scoring_game/features/campaigns/data/models/campaign_model.dart';
import 'package:scoring_game/features/campaigns/domain/entities/campaign.dart';
import 'package:scoring_game/features/campaigns/domain/repositories/campaign_repository.dart';

class CampaignRepositoryImpl implements CampaignRepository {
  final CampaignRemoteDataSource _remote;
  CampaignRepositoryImpl(this._remote);

  @override
  Future<List<Campaign>> fetchAll() async {
    final response = await _remote.fetchCampaigns();
    if (response.statusCode != 200) {
      throw Exception("Failed to fetch campaigns (${response.statusCode}).");
    }
    final decoded = response.data is String
        ? jsonDecode(response.data as String)
        : response.data;
    if (decoded is! Map || decoded['data'] is! List) {
      throw Exception("Unexpected campaigns response.");
    }
    final list = (decoded['data'] as List<dynamic>)
        .map((e) => CampaignModel.fromJson(e as Map<String, dynamic>))
        .map((e) => e.toDomain())
        .toList();
    return list;
  }
}
