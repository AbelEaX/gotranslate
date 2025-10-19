import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'app/presentation/providers/auth_provider.dart';
import 'app/presentation/providers/gamification_provider.dart';
import 'app/presentation/providers/theme_provider.dart';
import 'app/presentation/providers/translation_provider.dart';
import 'app/presentation/providers/user_provider.dart';
import 'app/presentation/screens/auth_screen.dart';
import 'app/presentation/screens/gamification_screen.dart';
import 'app/presentation/screens/history_screen.dart';
import 'app/presentation/screens/home_screen.dart';
import 'app/presentation/screens/submission_screen.dart';
import 'app/presentation/theme.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

final _router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
    GoRoute(path: '/auth', builder: (context, state) => const AuthScreen()),
    GoRoute(
      path: '/submit',
      builder: (context, state) => const SubmissionScreen(),
    ),
    GoRoute(
      path: '/history',
      builder: (context, state) => const HistoryScreen(),
    ),
    GoRoute(
      path: '/gamification',
      builder: (context, state) => const GamificationScreen(),
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => TranslationProvider()),
        ChangeNotifierProvider(create: (_) => GamificationProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp.router(
            title: 'Ugandan Language Translator',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.lightTheme, // For now, let's use the same theme
            themeMode: themeProvider.themeMode,
            routerConfig: _router,
          );
        },
      ),
    );
  }
}
