import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../component/custom_button.dart';
import '../component/custom_card.dart';
import '../util/app_colors.dart';
import '../route/app_router.dart';

/// Home Screen - Main screen of the application
/// Compatible with both Android and iOS
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: Text('Employee Face Scan', style: Theme.of(context).textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w600,
          color: AppColors.white,
        ), ),
        centerTitle: true,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(bottomLeft: Radius.circular(10), bottomRight: Radius.circular(10)),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomCard(
              title: 'Welcome',
              content: 'This is the home screen of the Employee Face Scan application. Use the buttons below to scan faces or view employee records.',
              backgroundColor: AppColors.secondaryTeal,
            ),
            const SizedBox(height: 24),
            CustomButton(
              key: const ValueKey('scan_face_button'),
              text: 'Scan Face',
              icon: Icons.face,
              onPressed: () {
                // Use direct navigation with the route path
                context.push('/face-scan');
              },
            ),
            const SizedBox(height: 16),
            CustomButton(
              key: const ValueKey('view_employees_button'),
              text: 'View Employees',
              icon: Icons.people,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Employee list feature coming soon'),
                    backgroundColor: AppColors.secondaryTeal,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            CustomButton(
              key: const ValueKey('settings_button'),
              text: 'Face Enrollment',
              icon: Icons.settings,
              isOutlined: true,
              onPressed: () {
                AppRouter.push(context, AppRouter.settings);
              },
            ),
          ],
        ),
      ),
    );
  }
}

