import 'package:cloud_firestore/cloud_firestore.dart';

import '../entities/translation.dart';
import '../repositories/translation_repository.dart';

class SubmitTranslation {
  final TranslationRepository repository;

  SubmitTranslation(this.repository);

  Future<void> call(String userId, String sourceLanguage, String targetLanguage, String originalText, String translatedText) async {
    final translation = Translation(
      id: ' ', // Firestore will generate the ID
      userId: userId,
      sourceLanguage: sourceLanguage,
      targetLanguage: targetLanguage,
      originalText: originalText,
      translatedText: translatedText,
      timestamp: Timestamp.now(),
    );
    return await repository.submitTranslation(translation);
  }
}
