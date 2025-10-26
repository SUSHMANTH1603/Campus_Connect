import 'package:flutter/material.dart';
import '../models/grade.dart';
import '../utils/app_colors.dart';
import '../widgets/animated_list_item.dart';

class GradebookScreen extends StatelessWidget {
  const GradebookScreen({super.key});

  static final List<StudentGrade> grades = [
    StudentGrade(studentName: 'Ravi Kumar', rollNo: '12345', subject: 'Data Structures', grade: 'A'),
    StudentGrade(studentName: 'Priya Sharma', rollNo: '12346', subject: 'Data Structures', grade: 'B+'),
    StudentGrade(studentName: 'Amit Singh', rollNo: '12347', subject: 'Data Structures', grade: 'A-'),
    StudentGrade(studentName: 'Sunita Rao', rollNo: '12348', subject: 'Data Structures', grade: 'C', isFailing: true),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gradebook - Data Structures'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: grades.length,
        itemBuilder: (context, index) {
          return AnimatedListItem(
            index: index,
            child: _GradeCard(grade: grades[index]),
          );
        },
      ),
    );
  }
}

class _GradeCard extends StatelessWidget {
  final StudentGrade grade;
  const _GradeCard({required this.grade});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: grade.isFailing ? AppColors.contentColorRed.withOpacity(0.1) : Theme.of(context).colorScheme.primary.withOpacity(0.1),
          child: Text(
            grade.grade,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: grade.isFailing ? AppColors.contentColorRed : Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
        title: Text(grade.studentName, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
        subtitle: Text('Roll No: ${grade.rollNo}'),
        trailing: IconButton(
          icon: const Icon(Icons.edit_outlined),
          onPressed: () {
            // Placeholder for edit functionality
          },
        ),
      ),
    );
  }
}

