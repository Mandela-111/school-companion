import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_companion/data/teacher_provider.dart';
import 'package:school_companion/ui/screens/class_details_screen.dart';
import 'package:school_companion/ui/theme/app_theme.dart';
import 'package:school_companion/ui/widgets/surface_card.dart';

/// Assigned class list for the teacher.
class ClassesScreen extends ConsumerWidget {
  const ClassesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final teacherState = ref.watch(teacherProvider);
    final classes = teacherState.classes;

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      itemCount: classes.length,
      itemBuilder: (context, index) {
        final schoolClass = classes[index];
        final summary = teacherState.summaryForClass(schoolClass.id);

        return SurfaceCard(
          color: Colors.lightGreen[300],
          margin: const EdgeInsets.only(bottom: 12),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => ClassDetailsScreen(classId: schoolClass.id),
              ),
            );
          },
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppTheme.primaryTint,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.class_rounded,
                  color: AppTheme.primary,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${schoolClass.name} · ${schoolClass.subject}',
                      style: AppTheme.section,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${schoolClass.room} · ${schoolClass.schedule}',
                      style: AppTheme.caption,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${schoolClass.students.length} students · ${summary.present}/${summary.total} present',
                      style: AppTheme.body.copyWith(color: AppTheme.primary),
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
      },
    );
  }
}
