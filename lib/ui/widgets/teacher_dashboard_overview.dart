import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_companion/data/teacher_provider.dart';
import 'package:school_companion/ui/screens/class_details_screen.dart';
import 'package:school_companion/ui/theme/app_theme.dart';
import 'package:school_companion/ui/widgets/surface_card.dart';

/// Overview tab for the teacher dashboard showing summary metrics, quick
/// actions, assigned classes, and recent announcements.
class TeacherDashboardOverview extends ConsumerWidget {
  final ValueChanged<int> onNavigateTab;

  const TeacherDashboardOverview({super.key, required this.onNavigateTab});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final teacherState = ref.watch(teacherProvider);
    final summary = teacherState.overallSummary;
    const teacherName = 'Ms. Carter';

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      children: [
        SurfaceCard(
          color: AppTheme.primaryTint,
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Welcome back, $teacherName', style: AppTheme.title),
                    const SizedBox(height: 6),
                    Text(
                      '${teacherState.classes.length} assigned classes · ${teacherState.totalStudents} students',
                      style: AppTheme.caption,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  color: AppTheme.surface,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.school_rounded,
                  color: AppTheme.primary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _MetricCard(
                value: '${summary.present}/${summary.total}',
                label: 'Present Today',
                valueColor: AppTheme.success,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _MetricCard(
                value: '${summary.attendanceRate.round()}%',
                label: 'Attendance Rate',
                valueColor: AppTheme.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        const Text('Quick Actions', style: AppTheme.section),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: () => onNavigateTab(1),
                icon: const Icon(Icons.class_rounded),
                label: const Text('View Classes'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => onNavigateTab(2),
                icon: const Icon(Icons.fact_check_rounded),
                label: const Text('Take Attendance'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        const Text('Assigned Classes', style: AppTheme.section),
        const SizedBox(height: 10),
        ...teacherState.classes.map((schoolClass) {
          final classSummary = teacherState.summaryForClass(schoolClass.id);
          return SurfaceCard(
            margin: const EdgeInsets.only(bottom: 10),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ClassDetailsScreen(classId: schoolClass.id),
                ),
              );
            },
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${schoolClass.name} · ${schoolClass.subject}',
                        style: AppTheme.body,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${schoolClass.room} · ${classSummary.present}/${classSummary.total} present',
                        style: AppTheme.caption,
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: AppTheme.inkMuted,
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: 14),
        const Text('Recent Updates', style: AppTheme.section),
        const SizedBox(height: 10),
        ...teacherState.announcements.map(
          (item) => SurfaceCard(
            margin: const EdgeInsets.only(bottom: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(item.title, style: AppTheme.body),
                    Text(item.timeLabel, style: AppTheme.caption),
                  ],
                ),
                const SizedBox(height: 4),
                Text(item.detail, style: AppTheme.caption),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String value;
  final String label;
  final Color valueColor;

  const _MetricCard({
    required this.value,
    required this.label,
    required this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: AppTheme.title.copyWith(color: valueColor)),
          const SizedBox(height: 4),
          Text(label, style: AppTheme.caption),
        ],
      ),
    );
  }
}
