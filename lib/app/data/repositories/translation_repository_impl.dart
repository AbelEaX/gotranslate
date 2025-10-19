import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../app/domain/entities/translation.dart';
import '../../../app/domain/repositories/translation_repository.dart';

class TranslationRepositoryImpl implements TranslationRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<void> submitTranslation(Translation translation) async {
    await _firestore.collection('translations').add(translation.toMap());
  }

  @override
  Stream<List<Translation>> getTranslationHistory(String userId) {
    return _firestore
        .collection('translations')
        .where('userId', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => Translation.fromMap(doc.id, doc.data())).toList();
    });
  }
}
