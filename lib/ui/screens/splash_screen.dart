import 'package:flutter/material.dart';
import 'package:school_companion/ui/theme/app_theme.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppTheme.surface.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Icon(
                Icons.school_outlined,
                size: 40,
                color: AppTheme.surface,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'School Companion',
              style: AppTheme.title.copyWith(color: AppTheme.surface),
            ),
            const SizedBox(height: 8),
            Text(
              'Connecting Parents & Teachers',
              style: AppTheme.caption.copyWith(
                color: AppTheme.surface.withValues(alpha: 0.75),
              ),
            ),
            const SizedBox(height: 48),
            const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: AppTheme.surface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
