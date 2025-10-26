import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/animated_list_item.dart';

class ExamPerformanceScreen extends StatelessWidget {
  const ExamPerformanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final semesters = ['5th Semester', '4th Semester', '3rd Semester', '2nd Semester', '1st Semester'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Exam Performance'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: semesters.length,
        itemBuilder: (context, index) {
          final isOngoing = index == 0;
          return AnimatedListItem(
            index: index,
            child: Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppColors.tilePink.withOpacity(0.5),
                  child: Text('0${semesters.length - index}', style: const TextStyle(color: AppColors.tilePinkIcon, fontWeight: FontWeight.bold)),
                ),
                title: Text(semesters[index]),
                subtitle: Text(isOngoing ? 'Ongoing' : 'Completed'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {},
              ),
            ),
          );
        },
      ),
    );
  }
}
