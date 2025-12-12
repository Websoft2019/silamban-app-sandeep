import 'package:scoring_game/features/auth/domain/entities/user.dart';

abstract class AuthRepository {
  Future<User> login(String email, String password);
  Future<User?> restoreSession();
  Future<void> logout();
}
