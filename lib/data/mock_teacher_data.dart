import 'package:school_companion/models/class_model.dart';
import 'package:school_companion/models/teacher_announcement.dart';

const List<Class> mockTeacherClasses = [
  Class(
    id: 'cls-5a',
    name: 'Grade 5A',
    subject: 'Mathematics',
    room: 'Room 204',
    schedule: 'Mon, Wed, Fri at 08:30',
    students: [
      Student(
        id: 'stu-101',
        name: 'Alex Doe',
        rollNumber: '5A-01',
        guardianName: 'Martha Doe',
        guardianPhone: '+1 (555) 210-4401',
        notes: 'Strong in fractions and mental arithmetic.',
      ),
      Student(
        id: 'stu-102',
        name: 'Sarah Jenkins',
        rollNumber: '5A-02',
        guardianName: 'David Jenkins',
        guardianPhone: '+1 (555) 210-4402',
        notes: 'Prefers visual geometry examples.',
      ),
      Student(
        id: 'stu-103',
        name: 'Michael Smith',
        rollNumber: '5A-03',
        guardianName: 'claire Smith',
        guardianPhone: '+1 (555) 210-4403',
        notes: 'Needs extra time on word problems.',
      ),
      Student(
        id: 'stu-104',
        name: 'Emma Watson',
        rollNumber: '5A-04',
        guardianName: 'Robert Watson',
        guardianPhone: '+1 (555) 210-4404',
        notes: 'Class representative for Term 2.',
      ),
      Student(
        id: 'stu-105',
        name: 'Daniel Okafor',
        rollNumber: '5A-05',
        guardianName: 'Grace Okafor',
        guardianPhone: '+1 (555) 210-4405',
      ),
    ],
  ),
  Class(
    id: 'cls-5b',
    name: 'Grade 5B',
    subject: 'Mathematics',
    room: 'Room 206',
    schedule: 'Tue, Thu at 10:00',
    students: [
      Student(
        id: 'stu-201',
        name: 'Liam Carter',
        rollNumber: '5B-01',
        guardianName: 'Hannah Carter',
        guardianPhone: '+1 (555) 310-7711',
      ),
      Student(
        id: 'stu-202',
        name: 'Olivia Chen',
        rollNumber: '5B-02',
        guardianName: 'Wei Chen',
        guardianPhone: '+1 (555) 310-7712',
        notes: 'Math club member.',
      ),
      Student(
        id: 'stu-203',
        name: 'Noah Patel',
        rollNumber: '5B-03',
        guardianName: 'Priya Patel',
        guardianPhone: '+1 (555) 310-7713',
      ),
      Student(
        id: 'stu-204',
        name: 'Sophia Mensah',
        rollNumber: '5B-04',
        guardianName: 'Kwame Mensah',
        guardianPhone: '+1 (555) 310-7714',
      ),
    ],
  ),
  Class(
    id: 'cls-6a',
    name: 'Grade 6A',
    subject: 'Science',
    room: 'Lab 102',
    schedule: 'Mon, Thu at 13:15',
    students: [
      Student(
        id: 'stu-301',
        name: 'Ethan Brooks',
        rollNumber: '6A-01',
        guardianName: 'Laura Brooks',
        guardianPhone: '+1 (555) 410-9021',
      ),
      Student(
        id: 'stu-302',
        name: 'Chloe Ramirez',
        rollNumber: '6A-02',
        guardianName: 'Carlos Ramirez',
        guardianPhone: '+1 (555) 410-9022',
        notes: 'Leading the solar system lab group.',
      ),
      Student(
        id: 'stu-303',
        name: 'Lucas Kim',
        rollNumber: '6A-03',
        guardianName: 'Min-ji Kim',
        guardianPhone: '+1 (555) 410-9023',
      ),
    ],
  ),
];

const List<TeacherAnnouncement> mockTeacherAnnouncements = [
  TeacherAnnouncement(
    id: 'ann-1',
    title: 'Midterm Marks Due',
    detail: 'Submit Grade 5A and 5B math scores before Friday 16:00.',
    timeLabel: 'Today, 09:15',
  ),
  TeacherAnnouncement(
    id: 'ann-2',
    title: 'Science Lab Prep',
    detail: 'Lab 102 microscopes are ready for Grade 6A afternoon session.',
    timeLabel: 'Yesterday',
  ),
];
