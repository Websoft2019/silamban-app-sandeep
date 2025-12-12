import 'package:scoring_game/features/auth/domain/entities/user.dart';
import 'package:scoring_game/features/auth/domain/repositories/auth_repository.dart';

class RestoreSessionUseCase {
  final AuthRepository _repository;
  RestoreSessionUseCase(this._repository);

  Future<User?> call() {
    return _repository.restoreSession();
  }
}
