import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_companion/data/teacher_provider.dart';
import 'package:school_companion/ui/screens/attendance_screen.dart';
import 'package:school_companion/ui/screens/student_details_screen.dart';
import 'package:school_companion/ui/theme/app_theme.dart';
import 'package:school_companion/ui/widgets/surface_card.dart';

class ClassDetailsScreen extends ConsumerWidget {
  final String classId;

  const ClassDetailsScreen({super.key, required this.classId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final teacherState = ref.watch(teacherProvider);
    final schoolClass = teacherState.classes.firstWhere((c) => c.id == classId);
    final summary = teacherState.summaryForClass(classId);
    final attendanceMap = teacherState.attendanceByClass[classId] ?? const {};

    return Scaffold(
      appBar: AppBar(title: Text(schoolClass.name)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          SurfaceCard(
            color: AppTheme.primaryTint,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(schoolClass.subject, style: AppTheme.title),
                const SizedBox(height: 6),
                Text(
                  '${schoolClass.room} · ${schoolClass.schedule}',
                  style: AppTheme.caption,
                ),
                const SizedBox(height: 12),
                Text(
                  'Today: ${summary.present} present, ${summary.absent} absent (${summary.total} total)',
                  style: AppTheme.body,
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              AttendanceScreen(initialClassId: classId),
                        ),
                      );
                    },
                    icon: const Icon(Icons.fact_check_rounded),
                    label: const Text('Take Attendance'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text('Students', style: AppTheme.section),
          const SizedBox(height: 10),
          ...schoolClass.students.map((student) {
            final isPresent = attendanceMap[student.id] ?? true;
            return SurfaceCard(
              margin: const EdgeInsets.only(bottom: 10),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => StudentDetailsScreen(
                      classId: classId,
                      studentId: student.id,
                    ),
                  ),
                );
              },
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryTint,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      student.name.substring(0, 1),
                      style: AppTheme.section.copyWith(color: AppTheme.primary),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(student.name, style: AppTheme.body),
                        Text('Roll ${student.rollNumber}', style: AppTheme.caption),
                      ],
                    ),
                  ),
                  Text(
                    isPresent ? 'Present' : 'Absent',
                    style: AppTheme.caption.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isPresent ? AppTheme.success : AppTheme.warning,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: AppTheme.inkMuted,
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
