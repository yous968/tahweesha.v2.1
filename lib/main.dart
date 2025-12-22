// lib/main.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'providers/budget_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'utils/theme.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => BudgetProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tahweesha',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const SplashScreen(),
      // Define named routes if you prefer, but we're using wrappers for simplicity.
      routes: {
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const AuthWrapper(),
      },
    );
  }
}

// Handles authentication logic to switch between MainWrapper and LoginScreen
class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    // For MVP, we assume splash navigates here. 
    // If isAuthenticated is false, LoginScreen shows.
    return authProvider.isAuthenticated
        ? const HomeScreen()
        : const LoginScreen();
  }
}