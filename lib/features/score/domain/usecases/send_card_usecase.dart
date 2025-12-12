import 'package:scoring_game/features/score/domain/repositories/score_repository.dart';

class SendCardUseCase {
  final ScoreRepository _repository;
  SendCardUseCase(this._repository);

  Future<void> call({
    required String playerId,
    required String groupId,
    required String cardType,
  }) {
    return _repository.sendCard(
      playerId: playerId,
      groupId: groupId,
      cardType: cardType,
    );
  }
}
