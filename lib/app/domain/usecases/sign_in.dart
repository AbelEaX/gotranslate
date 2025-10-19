import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;

import '../../domain/repositories/auth_repository.dart';

class SignIn {
  final AuthRepository repository;

  SignIn(this.repository);

  Future<firebase_auth.User?> call(String email, String password) async {
    return await repository.signInWithEmailAndPassword(email, password);
  }
}
