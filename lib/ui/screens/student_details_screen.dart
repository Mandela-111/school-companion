import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_companion/data/teacher_provider.dart';
import 'package:school_companion/ui/theme/app_theme.dart';
import 'package:school_companion/ui/widgets/surface_card.dart';

class StudentDetailsScreen extends ConsumerWidget {
  final String classId;
  final String studentId;

  const StudentDetailsScreen({
    super.key,
    required this.classId,
    required this.studentId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final teacherState = ref.watch(teacherProvider);
    final schoolClass = teacherState.classes.firstWhere((c) => c.id == classId);
    final student = schoolClass.students.firstWhere((s) => s.id == studentId);
    final isPresent =
        teacherState.attendanceByClass[classId]?[studentId] ?? true;

    return Scaffold(
      appBar: AppBar(title: const Text('Student Information')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          SurfaceCard(
            color: AppTheme.primaryTint,
            child: Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: AppTheme.surface,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    student.name.substring(0, 1),
                    style: AppTheme.title.copyWith(color: AppTheme.primary),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(student.name, style: AppTheme.title),
                      const SizedBox(height: 4),
                      Text(
                        '${schoolClass.name} · Roll ${student.rollNumber}',
                        style: AppTheme.caption,
                      ),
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
                const Text('Attendance Today', style: AppTheme.section),
                const SizedBox(height: 8),
                Text(
                  isPresent ? 'Present' : 'Absent',
                  style: AppTheme.body.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isPresent ? AppTheme.success : AppTheme.warning,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Guardian Contact', style: AppTheme.section),
                const SizedBox(height: 8),
                Text(student.guardianName, style: AppTheme.body),
                const SizedBox(height: 4),
                Text(student.guardianPhone, style: AppTheme.caption),
              ],
            ),
          ),
          if (student.notes.isNotEmpty) ...[
            const SizedBox(height: 12),
            SurfaceCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Teacher Notes', style: AppTheme.section),
                  const SizedBox(height: 8),
                  Text(student.notes, style: AppTheme.body),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
