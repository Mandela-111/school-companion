import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_companion/data/teacher_provider.dart';
import 'package:school_companion/ui/theme/app_theme.dart';
import 'package:school_companion/ui/widgets/surface_card.dart';

/// Attendance register for a selected class with local state persistence.
class AttendanceScreen extends ConsumerStatefulWidget {
  final String? initialClassId;

  const AttendanceScreen({super.key, this.initialClassId});

  @override
  ConsumerState<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends ConsumerState<AttendanceScreen> {
  String? _selectedClassId;

  @override
  void initState() {
    super.initState();
    _selectedClassId = widget.initialClassId;
  }

  @override
  Widget build(BuildContext context) {
    final teacherState = ref.watch(teacherProvider);
    final classes = teacherState.classes;
    final activeClassId = _selectedClassId ?? classes.first.id;
    final activeClass = classes.firstWhere(
      (c) => c.id == activeClassId,
      orElse: () => classes.first,
    );
    final summary = teacherState.summaryForClass(activeClass.id);
    final attendanceMap =
        teacherState.attendanceByClass[activeClass.id] ?? const {};

    final body = ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      children: [
        SurfaceCard(
          child: DropdownButtonFormField<String>(
            initialValue: activeClass.id,
            decoration: const InputDecoration(
              labelText: 'Select Class',
              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            items: classes
                .map(
                  (c) => DropdownMenuItem(
                    value: c.id,
                    child: Text('${c.name} · ${c.subject}'),
                  ),
                )
                .toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() => _selectedClassId = value);
              }
            },
          ),
        ),
        const SizedBox(height: 12),
        SurfaceCard(
          color: AppTheme.primaryTint,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${activeClass.name} Summary', style: AppTheme.section),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _SummaryMetric(
                    label: 'Present',
                    value: '${summary.present}',
                    color: AppTheme.success,
                  ),
                  _SummaryMetric(
                    label: 'Absent',
                    value: '${summary.absent}',
                    color: AppTheme.warning,
                  ),
                  _SummaryMetric(
                    label: 'Total',
                    value: '${summary.total}',
                    color: AppTheme.primary,
                  ),
                  _SummaryMetric(
                    label: 'Rate',
                    value: '${summary.attendanceRate.round()}%',
                    color: AppTheme.ink,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => ref
                          .read(teacherProvider.notifier)
                          .markAll(activeClass.id, true),
                      child: const Text('All Present'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => ref
                          .read(teacherProvider.notifier)
                          .markAll(activeClass.id, false),
                      child: const Text('All Absent'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        const Text('Student Register', style: AppTheme.section),
        const SizedBox(height: 10),
        ...activeClass.students.map((student) {
          final isPresent = attendanceMap[student.id] ?? true;
          return SurfaceCard(
            margin: const EdgeInsets.only(bottom: 10),
            onTap: () => ref
                .read(teacherProvider.notifier)
                .toggleAttendance(activeClass.id, student.id),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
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
                const SizedBox(width: 8),
                Switch.adaptive(
                  value: isPresent,
                  activeTrackColor: AppTheme.success,
                  onChanged: (_) => ref
                      .read(teacherProvider.notifier)
                      .toggleAttendance(activeClass.id, student.id),
                ),
              ],
            ),
          );
        }),
      ],
    );

    if (widget.initialClassId != null) {
      return Scaffold(
        appBar: AppBar(title: Text('${activeClass.name} Attendance')),
        body: body,
      );
    }

    return body;
  }
}

class _SummaryMetric extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _SummaryMetric({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: AppTheme.section.copyWith(color: color)),
        Text(label, style: AppTheme.caption),
      ],
    );
  }
}
