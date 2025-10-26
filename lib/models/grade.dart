class StudentGrade {
  final String studentName;
  final String rollNo;
  final String subject;
  final String grade;
  final bool isFailing;

  StudentGrade({
    required this.studentName,
    required this.rollNo,
    required this.subject,
    required this.grade,
    this.isFailing = false,
  });
}

