import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_companion/data/auth_provider.dart';
import 'package:school_companion/data/teacher_provider.dart';
import 'package:school_companion/ui/theme/app_theme.dart';
import 'package:school_companion/ui/widgets/surface_card.dart';

/// Basic teacher profile screen with account info and sign-out action.
class TeacherProfileScreen extends ConsumerWidget {
  const TeacherProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final teacherState = ref.watch(teacherProvider);

    const displayName = 'Ms. Carter';
    const email = 'carter.teacher@schoolcompanion.local';

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      children: [
        SurfaceCard(
          color: AppTheme.primaryTint,
          child: Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(14),
                ),
                alignment: Alignment.center,
                child: Text(
                  displayName.substring(0, 1).toUpperCase(),
                  style: AppTheme.title.copyWith(color: AppTheme.primary),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(displayName, style: AppTheme.title),
                    const SizedBox(height: 4),
                    Text(email, style: AppTheme.caption),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Teaching Summary', style: AppTheme.section),
              const SizedBox(height: 10),
              Text(
                'Assigned Classes: ${teacherState.classes.length}',
                style: AppTheme.body,
              ),
              const SizedBox(height: 4),
              Text(
                'Total Students: ${teacherState.totalStudents}',
                style: AppTheme.body,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: () => ref.read(authNotifierProvider.notifier).logout(),
            icon: const Icon(Icons.logout_rounded),
            label: const Text('Sign Out'),
          ),
        ),
      ],
    );
  }
}
