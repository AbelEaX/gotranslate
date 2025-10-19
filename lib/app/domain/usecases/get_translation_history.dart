import '../../domain/entities/translation.dart';
import '../../domain/repositories/translation_repository.dart';

class GetTranslationHistory {
  final TranslationRepository repository;

  GetTranslationHistory(this.repository);

  Stream<List<Translation>> call(String userId) {
    return repository.getTranslationHistory(userId);
  }
}
