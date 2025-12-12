import 'dart:convert';

import 'package:scoring_game/features/campaign_detail/data/datasources/campaign_detail_remote_data_source.dart';
import 'package:scoring_game/features/campaign_detail/data/models/group_model.dart';
import 'package:scoring_game/features/campaign_detail/domain/entities/campaign_detail.dart';
import 'package:scoring_game/features/campaign_detail/domain/repositories/campaign_detail_repository.dart';
import 'package:scoring_game/features/campaigns/data/models/campaign_model.dart';

class CampaignDetailRepositoryImpl implements CampaignDetailRepository {
  final CampaignDetailRemoteDataSource _remote;
  CampaignDetailRepositoryImpl(this._remote);

  @override
  Future<CampaignDetail> fetchDetail(String id) async {
    final response = await _remote.fetchDetail(id);
    if (response.statusCode != 200) {
      throw Exception(
          "Failed to fetch campaign detail (${response.statusCode}).");
    }
    final decoded = response.data is String
        ? jsonDecode(response.data as String)
        : response.data;
    if (decoded is! Map ||
        decoded['data'] is! Map ||
        decoded['data']['campaign'] is! Map ||
        decoded['data']['groups'] is! List) {
      throw Exception("Unexpected campaign detail response.");
    }
    final campaign = CampaignModel.fromJson(
      decoded['data']['campaign'] as Map<String, dynamic>,
    ).toDomain();
    final groups = (decoded['data']['groups'] as List<dynamic>)
        .map((e) => GroupModel.fromJson(e as Map<String, dynamic>))
        .map((e) => e.toDomain())
        .toList();
    return CampaignDetail(campaign: campaign, groups: groups);
  }
}
