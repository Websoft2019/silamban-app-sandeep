import 'package:scoring_game/features/score/domain/repositories/score_repository.dart';

class GetScoreUseCase {
  final ScoreRepository _repository;
  GetScoreUseCase(this._repository);

  Future<(double, String)> call({
    required String playerId,
    required String groupId,
  }) {
    return _repository.fetchScore(playerId: playerId, groupId: groupId);
  }
}
