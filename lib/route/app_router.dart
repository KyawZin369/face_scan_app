import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screen/home_screen.dart';
import '../screen/splash_screen.dart';
import '../screen/face_scan_screen.dart';
import '../screen/settings_screen.dart';

/// Centralized router component - All routes are defined here
/// To add new routes or pages, only modify this file
class AppRouter {
  // Route names - centralized constants
  static const String splash = '/';
  static const String home = '/home';
  static const String faceScan = '/face-scan';
  static const String settings = '/settings';

  /// Main router configuration
  /// This is the single source of truth for all routes in the app
  static final GoRouter router = GoRouter(
    initialLocation: splash,
    debugLogDiagnostics: true, // Enable debug logging to see navigation issues
    routes: [
      // Splash Screen
      GoRoute(
        path: splash,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      
      // Home Screen
      GoRoute(
        path: home,
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      
      // Face Scan Screen
      GoRoute(
        path: faceScan,
        name: 'face-scan',
        builder: (context, state) {
          try {
            return const FaceScanScreen();
          } catch (e) {
            // If screen fails to build, show error
            return Scaffold(
              appBar: AppBar(title: const Text('Error')),
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error, size: 64, color: Colors.red),
                    const SizedBox(height: 16),
                    Text('Error loading screen: $e'),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => context.go(home),
                      child: const Text('Go to Home'),
                    ),
                  ],
                ),
              ),
            );
          }
        },
      ),
      
      // Settings Screen (Face Enrollment)
      GoRoute(
        path: settings,
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
    
    // Error handling
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(
        title: const Text('Page Not Found'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 24),
              const Text(
                'Page Not Found',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'The requested page could not be found.',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Route: ${state.uri}',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[500],
                  fontFamily: 'monospace',
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: () => context.go(home),
                icon: const Icon(Icons.home),
                label: const Text('Go to Home'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => context.go(splash),
                child: const Text('Go to Splash Screen'),
              ),
            ],
          ),
        ),
      ),
    ),
  );

  /// Helper method to navigate to a route
  /// Usage: AppRouter.navigateTo(context, AppRouter.home);
  static void navigateTo(BuildContext context, String route) {
    context.go(route);
  }

  /// Helper method to push a new route
  /// Usage: AppRouter.push(context, AppRouter.profile);
  static void push(BuildContext context, String route) {
    context.push(route);
  }

  /// Helper method to pop current route
  static void pop(BuildContext context) {
    context.pop();
  }
}

