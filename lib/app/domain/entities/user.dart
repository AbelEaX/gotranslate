import 'package:flutter/foundation.dart';

@immutable
class User {
  final String id;
  final String email;
  final int points;
  final List<String> badges;

  const User({
    required this.id,
    required this.email,
    this.points = 0,
    this.badges = const [],
  });

  User copyWith({
    String? id,
    String? email,
    int? points,
    List<String>? badges,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      points: points ?? this.points,
      badges: badges ?? this.badges,
    );
  }
}
