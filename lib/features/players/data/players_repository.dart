import 'dart:convert';

import 'package:scoring_game/features/campaign_detail/data/models/group_model.dart';
import 'package:scoring_game/features/campaign_detail/domain/entities/group.dart';
import 'package:scoring_game/features/campaigns/data/models/campaign_model.dart';
import 'package:scoring_game/features/campaigns/domain/entities/campaign.dart';
import 'package:scoring_game/features/players/data/datasources/players_remote_data_source.dart';
import 'package:scoring_game/features/players/data/models/player_model.dart';
import 'package:scoring_game/features/players/domain/entities/player.dart';
import 'package:scoring_game/features/players/domain/repositories/players_repository.dart';

class PlayersRepositoryImpl implements PlayersRepository {
  final PlayersRemoteDataSource _remote;
  PlayersRepositoryImpl(this._remote);

  @override
  Future<(Campaign, Group, List<Player>)> fetchPlayers(String groupId) async {
    final response = await _remote.fetchPlayers(groupId);
    if (response.statusCode != 200) {
      throw Exception("Failed to fetch players (${response.statusCode}).");
    }
    final decoded = response.data is String
        ? jsonDecode(response.data as String)
        : response.data;
    if (decoded is! Map ||
        decoded['data'] is! Map ||
        decoded['data']['group'] is! Map ||
        decoded['data']['campaign'] is! Map ||
        decoded['data']['players'] is! List) {
      throw Exception("Unexpected players response.");
    }
    final group =
        GroupModel.fromJson(decoded['data']['group'] as Map<String, dynamic>)
            .toDomain();
    final campaign = CampaignModel.fromJson(
            decoded['data']['campaign'] as Map<String, dynamic>)
        .toDomain();
    final players = (decoded['data']['players'] as List<dynamic>)
        .map((e) => PlayerModel.fromJson(e as Map<String, dynamic>))
        .map((e) => e.toDomain())
        .toList();
    return (campaign, group, players);
  }
}
