import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;

import '../../domain/repositories/auth_repository.dart';

class SignUp {
  final AuthRepository repository;

  SignUp(this.repository);

  Future<firebase_auth.User?> call(String email, String password) async {
    return await repository.signUpWithEmailAndPassword(email, password);
  }
}
