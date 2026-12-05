import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_companion/data/auth_provider.dart';
import 'package:school_companion/data/school_provider.dart';
import 'package:school_companion/models/app_exception.dart';
import 'package:school_companion/ui/theme/app_theme.dart';
import 'package:school_companion/ui/widgets/surface_card.dart';

class ParentDashboardScreen extends ConsumerWidget {
  const ParentDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // hardcoded it becaaaaaause this is a demo
    const studentId = 'std_001';
    final attendanceData = ref.watch(studentAttendanceProvider(studentId));
    final gradesData = ref.watch(studentGradesProvider(studentId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Parent Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            onPressed: () => ref.read(authNotifierProvider.notifier).logout(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Student Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.primary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: AppTheme.surface.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.person_outline,
                      color: AppTheme.surface,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Alex Doe',
                        style: AppTheme.section.copyWith(color: AppTheme.surface),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Grade 5A • St. Jude Academy',
                        style: AppTheme.caption.copyWith(
                          color: AppTheme.surface.withValues(alpha: 0.78),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            const Text('Today\'s Attendance', style: AppTheme.section),
            const SizedBox(height: 12),

            attendanceData.when(
              data: (att) => SurfaceCard(
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppTheme.success.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        color: AppTheme.success,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            att.status.name.toUpperCase(),
                            style: AppTheme.body.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppTheme.success,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text('Marked at ${att.date}', style: AppTheme.caption),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              error: (err, stack) => _buildErrorCard(
                () => ref.refresh(studentAttendanceProvider(studentId)),
                err,
              ),
              loading: () => const Center(child: CircularProgressIndicator()),
            ),

            const SizedBox(height: 28),
            const Text('Academic Performance (Term 1)', style: AppTheme.section),
            const SizedBox(height: 12),

            gradesData.when(
              data: (grades) => Column(
                children: grades
                    .map(
                      (g) => SurfaceCard(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    g.subject,
                                    style: AppTheme.body.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text('Term: ${g.term}', style: AppTheme.caption),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  '${g.score.toInt()}%',
                                  style: AppTheme.section.copyWith(
                                    color: AppTheme.primary,
                                  ),
                                ),
                                Text(
                                  'Grade ${g.grade}',
                                  style: AppTheme.caption,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
              error: (err, stack) => _buildErrorCard(
                () => ref.refresh(studentGradesProvider(studentId)),
                err,
              ),
              loading: () => const Center(child: CircularProgressIndicator()),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorCard(VoidCallback onRetry, Object err) {
    if (err is NetworkException) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.warning.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            const Icon(Icons.wifi_off_rounded, color: AppTheme.warning),
            const SizedBox(width: 12),
            Expanded(child: Text(err.message, style: AppTheme.body)),
            TextButton(
              onPressed: onRetry,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }
    return Text(err.toString(), style: AppTheme.body);
  }
}
