// lib/models/student.dart

class Student {
  final String id;
  final String name;
  final bool isPresent;

  const Student({
    required this.id,
    required this.name,
    this.isPresent = false,
  });

  // Returns a new Student with updated fields (immutable pattern)
  Student copyWith({bool? isPresent}) {
    return Student(
      id: id,
      name: name,
      isPresent: isPresent ?? this.isPresent,
    );
  }
}

