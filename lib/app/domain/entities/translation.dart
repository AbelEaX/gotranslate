import 'package:cloud_firestore/cloud_firestore.dart';

class Translation {
  final String id;
  final String userId;
  final String sourceLanguage;
  final String targetLanguage;
  final String originalText;
  final String translatedText;
  final Timestamp timestamp;

  Translation({
    required this.id,
    required this.userId,
    required this.sourceLanguage,
    required this.targetLanguage,
    required this.originalText,
    required this.translatedText,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'sourceLanguage': sourceLanguage,
      'targetLanguage': targetLanguage,
      'originalText': originalText,
      'translatedText': translatedText,
      'timestamp': timestamp,
    };
  }

  factory Translation.fromMap(String id, Map<String, dynamic> map) {
    return Translation(
      id: id,
      userId: map['userId'] ?? '',
      sourceLanguage: map['sourceLanguage'] ?? '',
      targetLanguage: map['targetLanguage'] ?? '',
      originalText: map['originalText'] ?? '',
      translatedText: map['translatedText'] ?? '',
      timestamp: map['timestamp'] ?? Timestamp.now(),
    );
  }
}
