abstract class ScoreRepository {
  Future<(double, String)> fetchScore({
    required String playerId,
    required String groupId,
  });

  Future<double?> updateScore({
    required String playerId,
    required String groupId,
    required bool add,
  });

  Future<void> sendCard({
    required String playerId,
    required String groupId,
    required String cardType,
  });

  Future<bool> finish({
    required String playerId,
    required String groupId,
  });
}
