import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_companion/data/mock_teacher_data.dart';
import 'package:school_companion/models/attendance_summary.dart';
import 'package:school_companion/models/class_model.dart';
import 'package:school_companion/models/teacher_announcement.dart';

/// Local state for the teacher's assigned classes, attendance, and updates.
class TeacherState {
  final List<Class> classes;
  final Map<String, Map<String, bool>> attendanceByClass;
  final List<TeacherAnnouncement> announcements;

  const TeacherState({
    required this.classes,
    required this.attendanceByClass,
    required this.announcements,
  });

  TeacherState copyWith({
    List<Class>? classes,
    Map<String, Map<String, bool>>? attendanceByClass,
    List<TeacherAnnouncement>? announcements,
  }) {
    return TeacherState(
      classes: classes ?? this.classes,
      attendanceByClass: attendanceByClass ?? this.attendanceByClass,
      announcements: announcements ?? this.announcements,
    );
  }

  int get totalStudents =>
      classes.fold(0, (sum, cls) => sum + cls.students.length);

  AttendanceSummary summaryForClass(String classId) {
    final cls = classes.firstWhere(
      (c) => c.id == classId,
      orElse: () => classes.first,
    );
    final classMap = attendanceByClass[cls.id] ?? const {};
    int present = 0;
    for (final student in cls.students) {
      if (classMap[student.id] ?? true) {
        present++;
      }
    }
    final total = cls.students.length;
    return AttendanceSummary(
      present: present,
      absent: total - present,
      total: total,
    );
  }

  AttendanceSummary get overallSummary {
    int present = 0;
    int total = 0;
    for (final cls in classes) {
      final summary = summaryForClass(cls.id);
      present += summary.present;
      total += summary.total;
    }
    return AttendanceSummary(
      present: present,
      absent: total - present,
      total: total,
    );
  }
}

class TeacherNotifier extends Notifier<TeacherState> {
  @override
  TeacherState build() {
    final classes = mockTeacherClasses;
    final initialAttendance = <String, Map<String, bool>>{
      for (final cls in classes)
        cls.id: {
          for (final student in cls.students) student.id: true,
        },
    };
    return TeacherState(
      classes: classes,
      attendanceByClass: initialAttendance,
      announcements: mockTeacherAnnouncements,
    );
  }

  void toggleAttendance(String classId, String studentId) {
    final currentMap = Map<String, bool>.from(
      state.attendanceByClass[classId] ?? const {},
    );
    final currentValue = currentMap[studentId] ?? true;
    currentMap[studentId] = !currentValue;

    final updated = Map<String, Map<String, bool>>.from(
      state.attendanceByClass,
    );
    updated[classId] = currentMap;
    state = state.copyWith(attendanceByClass: updated);
  }

  void markAll(String classId, bool isPresent) {
    final cls = state.classes.firstWhere((c) => c.id == classId);
    final updated = Map<String, Map<String, bool>>.from(
      state.attendanceByClass,
    );
    updated[classId] = {
      for (final student in cls.students) student.id: isPresent,
    };
    state = state.copyWith(attendanceByClass: updated);
  }
}

final teacherProvider = NotifierProvider<TeacherNotifier, TeacherState>(
  TeacherNotifier.new,
);
