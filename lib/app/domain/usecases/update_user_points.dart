import '../repositories/user_repository.dart';

class UpdateUserPoints {
  final UserRepository repository;

  UpdateUserPoints(this.repository);

  Future<void> call(String userId, int points) async {
    return await repository.updateUserPoints(userId, points);
  }
}
