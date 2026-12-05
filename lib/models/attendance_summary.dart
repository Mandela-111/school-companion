class AttendanceSummary {
  final int present;
  final int absent;
  final int total;

  const AttendanceSummary({
    required this.present,
    required this.absent,
    required this.total,
  });

  double get attendanceRate => total == 0 ? 0 : (present / total) * 100;
}
