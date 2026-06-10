// lib/providers/attendance_provider.dart
import 'package:flutter/foundation.dart';
import '../model/student.dart';


/// ChangeNotifier class that manages all 10 students and their attendance state.
///
/// - ChangeNotifier: lets widgets "listen" to this class.
/// - notifyListeners(): called after every state change so listening
///   widgets automatically rebuild with the latest data.
class AttendanceProvider extends ChangeNotifier {

  // 10 static students — all absent by default
  final List<Student> _students = [
    Student(id: 's1',  name: 'Alamin'),
    Student(id: 's2',  name: 'Evan'),
    Student(id: 's3',  name: 'Sabina'),
    Student(id: 's4',  name: 'khaled'),
    Student(id: 's5',  name: 'Emma '),
    Student(id: 's6',  name: 'Faronki '),
    Student(id: 's7',  name: 'atik'),
    Student(id: 's8',  name: 'Hena'),
    Student(id: 's9',  name: 'Isra '),
    Student(id: 's10', name: 'Jovan'),
  ];

  // Read-only list exposed to the UI
  List<Student> get students => List.unmodifiable(_students);

  // Counts
  int get totalStudents => _students.length;
  int get presentCount  => _students.where((s) => s.isPresent).length;
  int get absentCount   => totalStudents - presentCount;

  List<String> get presentNames =>
      _students.where((s) => s.isPresent).map((s) => s.name).toList();

  List<String> get absentNames =>
      _students.where((s) => !s.isPresent).map((s) => s.name).toList();

  /// Flips the attendance status of one student.
  /// notifyListeners() triggers a UI rebuild in every Consumer widget.
  void toggleAttendance(String studentId) {
    final index = _students.indexWhere((s) => s.id == studentId);
    if (index == -1) return;

    _students[index] = _students[index].copyWith(
      isPresent: !_students[index].isPresent,
    );
    

    notifyListeners(); // <-- crucial: tells Flutter to rebuild UI
  }
}

