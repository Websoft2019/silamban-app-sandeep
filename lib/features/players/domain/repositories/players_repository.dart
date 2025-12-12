import 'package:scoring_game/features/campaign_detail/domain/entities/group.dart';
import 'package:scoring_game/features/campaigns/domain/entities/campaign.dart';
import 'package:scoring_game/features/players/domain/entities/player.dart';

abstract class PlayersRepository {
  Future<(Campaign, Group, List<Player>)> fetchPlayers(String groupId);
}
