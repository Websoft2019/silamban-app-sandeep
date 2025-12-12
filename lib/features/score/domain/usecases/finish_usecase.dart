import 'package:scoring_game/features/score/domain/repositories/score_repository.dart';

class FinishUseCase {
  final ScoreRepository _repository;
  FinishUseCase(this._repository);

  Future<bool> call({
    required String playerId,
    required String groupId,
  }) {
    return _repository.finish(playerId: playerId, groupId: groupId);
  }
}
