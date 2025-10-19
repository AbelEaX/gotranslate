import '../entities/user.dart';

abstract class UserRepository {
  Future<User?> getUser();
  Future<void> updateUserPoints(String userId, int points);
}
