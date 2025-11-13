import 'package:flutter/material.dart';
import 'route/app_router.dart';
import 'util/theme_config.dart';

/// Main entry point of the application
/// All routing is handled by AppRouter - single source of truth
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Employee Face Scan',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      // All routing is handled by AppRouter
      // To add new routes or pages, only modify lib/route/app_router.dart
      routerConfig: AppRouter.router,
    );
  }
}
