import 'dart:async';

import 'package:flutter/material.dart';

import '../../../app/data/repositories/translation_repository_impl.dart';
import '../../../app/data/repositories/user_repository_impl.dart';
import '../../../app/domain/entities/translation.dart';
import '../../../app/domain/usecases/get_translation_history.dart';
import '../../../app/domain/usecases/submit_translation.dart';
import '../../../app/domain/usecases/update_user_points.dart';

class TranslationProvider with ChangeNotifier {
  final SubmitTranslation _submitTranslation;
  final GetTranslationHistory _getTranslationHistory;
  final UpdateUserPoints _updateUserPoints;

  TranslationProvider()
      : _submitTranslation = SubmitTranslation(TranslationRepositoryImpl()),
        _getTranslationHistory = GetTranslationHistory(TranslationRepositoryImpl()),
        _updateUserPoints = UpdateUserPoints(UserRepositoryImpl());

  late Stream<List<Translation>> _historyStream;
  Stream<List<Translation>> get historyStream => _historyStream;

  Future<void> submitTranslation(
    String userId,
    String sourceLanguage,
    String targetLanguage,
    String originalText,
    String translatedText,
  ) async {
    await _submitTranslation(
        userId, sourceLanguage, targetLanguage, originalText, translatedText);
    await _updateUserPoints(userId, 10); // Award 10 points for each submission
  }

  void loadHistory(String userId) {
    _historyStream = _getTranslationHistory(userId);
    notifyListeners();
  }
}
