import 'package:scoring_game/features/campaign_detail/domain/entities/group.dart';
import 'package:scoring_game/features/campaigns/domain/entities/campaign.dart';
import 'package:scoring_game/features/players/domain/entities/player.dart';
import 'package:scoring_game/features/players/domain/repositories/players_repository.dart';

class GetPlayersUseCase {
  final PlayersRepository _repository;
  GetPlayersUseCase(this._repository);

  Future<(Campaign, Group, List<Player>)> call(String groupId) {
    return _repository.fetchPlayers(groupId);
  }
}
