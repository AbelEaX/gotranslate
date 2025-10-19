import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;

import '../../domain/entities/user.dart';

abstract class AuthRepository {
  Future<User?> get currentUser;
  Future<firebase_auth.User?> signInWithEmailAndPassword(String email, String password);
  Future<firebase_auth.User?> signUpWithEmailAndPassword(String email, String password);
  Future<void> signOut();
}
