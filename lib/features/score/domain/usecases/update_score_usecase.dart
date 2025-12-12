import 'package:scoring_game/features/score/domain/repositories/score_repository.dart';

class UpdateScoreUseCase {
  final ScoreRepository _repository;
  UpdateScoreUseCase(this._repository);

  Future<double?> call({
    required String playerId,
    required String groupId,
    required bool add,
  }) {
    return _repository.updateScore(
      playerId: playerId,
      groupId: groupId,
      add: add,
    );
  }
}
