import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:flutter/material.dart';

import '../../../app/data/repositories/auth_repository_impl.dart';
import '../../../app/domain/usecases/sign_in.dart';
import '../../../app/domain/usecases/sign_up.dart';
import '../../../app/domain/usecases/sign_out.dart';

class AuthProvider with ChangeNotifier {
  final SignIn _signIn;
  final SignUp _signUp;
  final SignOut _signOut;

  AuthProvider() : 
    _signIn = SignIn(AuthRepositoryImpl()),
    _signUp = SignUp(AuthRepositoryImpl()),
    _signOut = SignOut(AuthRepositoryImpl());

  firebase_auth.User? _user;
  firebase_auth.User? get user => _user;

  Future<void> signIn(String email, String password) async {
    _user = await _signIn(email, password);
    notifyListeners();
  }

  Future<void> signUp(String email, String password) async {
    _user = await _signUp(email, password);
    notifyListeners();
  }

  Future<void> signOut() async {
    await _signOut();
    _user = null;
    notifyListeners();
  }
}
