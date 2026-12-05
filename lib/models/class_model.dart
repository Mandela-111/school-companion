class Student {
  final String id;
  final String name;
  final String rollNumber;
  final String guardianName;
  final String guardianPhone;
  final String notes;

  const Student({
    required this.id,
    required this.name,
    required this.rollNumber,
    required this.guardianName,
    required this.guardianPhone,
    this.notes =
    'This is a default note I\'m assigning to every one without a custom note.',
  });
}

class Class {
  final String id;
  final String name;
  final String subject;
  final String room;
  final String schedule;
  final List<Student> students;

  const Class({
    required this.id,
    required this.name,
    required this.subject,
    required this.room,
    required this.schedule,
    required this.students,
  });
}
