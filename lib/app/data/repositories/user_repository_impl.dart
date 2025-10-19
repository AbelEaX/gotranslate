import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/user.dart' as app_user;
import '../../domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<app_user.User?> getUser() async {
    final user = _firebaseAuth.currentUser;
    if (user == null) {
      return null;
    }
    final doc = await _firestore.collection('users').doc(user.uid).get();
    return app_user.User(
      id: user.uid,
      email: user.email!,
      points: doc.data()?['points'] ?? 0,
      badges: List<String>.from(doc.data()?['badges'] ?? []),
    );
  }

  @override
  Future<void> updateUserPoints(String userId, int points) async {
    await _firestore.collection('users').doc(userId).update({
      'points': FieldValue.increment(points),
    });
  }
}
