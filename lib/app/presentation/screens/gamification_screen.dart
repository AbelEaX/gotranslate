import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/gamification_provider.dart';

class GamificationScreen extends StatefulWidget {
  const GamificationScreen({super.key});

  @override
  State<GamificationScreen> createState() => _GamificationScreenState();
}

class _GamificationScreenState extends State<GamificationScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<GamificationProvider>(context, listen: false).loadUser();
  }

  @override
  Widget build(BuildContext context) {
    final gamificationProvider = Provider.of<GamificationProvider>(context);
    final user = gamificationProvider.user;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Progress'),
      ),
      body: user == null
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total Points: ${user.points}',
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Your Badges:',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  user.badges.isEmpty
                      ? const Text('No badges yet. Keep contributing!')
                      : Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: user.badges
                              .map((badge) => Chip(
                                    label: Text(badge),
                                    avatar: const Icon(Icons.star),
                                  ))
                              .toList(),
                        ),
                ],
              ),
            ),
    );
  }
}
