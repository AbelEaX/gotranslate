import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../providers/user_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final userProvider = Provider.of<UserProvider>(context);

    // Load user data when the screen is built
    if (authProvider.user != null && userProvider.user == null) {
      userProvider.loadUser();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          if (authProvider.user != null)
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () {
                authProvider.signOut();
              },
            ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (authProvider.user != null)
              Column(
                children: [
                  Text('Welcome, ${userProvider.user?.email ?? ''}'),
                  const SizedBox(height: 20),
                ],
              ),
            ElevatedButton(
              onPressed: () => context.go('/submit'),
              child: const Text('Submit a Translation'),
            ),
            ElevatedButton(
              onPressed: () => context.go('/history'),
              child: const Text('View Submission History'),
            ),
            ElevatedButton(
              onPressed: () => context.go('/gamification'),
              child: const Text('View Your Progress'),
            ),
            if (authProvider.user == null)
              ElevatedButton(
                onPressed: () => context.go('/auth'),
                child: const Text('Login/Register'),
              ),
          ],
        ),
      ),
    );
  }
}
