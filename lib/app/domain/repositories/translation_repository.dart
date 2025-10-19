import '../entities/translation.dart';

abstract class TranslationRepository {
  Future<void> submitTranslation(Translation translation);
  Stream<List<Translation>> getTranslationHistory(String userId);
}
