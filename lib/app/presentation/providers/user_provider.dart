import 'package:flutter/material.dart';

import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/get_current_user.dart';

class UserProvider with ChangeNotifier {
  final GetCurrentUser _getCurrentUser;

  UserProvider() : _getCurrentUser = GetCurrentUser(AuthRepositoryImpl());

  User? _user;
  User? get user => _user;

  Future<void> loadUser() async {
    _user = await _getCurrentUser();
    notifyListeners();
  }
}
