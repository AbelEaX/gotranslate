import 'package:flutter/material.dart';

import '../../data/repositories/user_repository_impl.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/get_user.dart';

class GamificationProvider with ChangeNotifier {
  final GetUser _getUser;

  GamificationProvider() : _getUser = GetUser(UserRepositoryImpl());

  User? _user;
  User? get user => _user;

  Future<void> loadUser() async {
    _user = await _getUser();
    notifyListeners();
  }
}
