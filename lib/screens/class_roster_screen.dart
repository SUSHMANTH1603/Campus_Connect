import 'package:flutter/material.dart';
import '../models/student_roster.dart';
import '../utils/app_colors.dart';
import '../widgets/animated_list_item.dart';

class ClassRosterScreen extends StatelessWidget {
  const ClassRosterScreen({super.key});

  static final List<RosterStudent> roster = [
    RosterStudent(name: 'G Sushmanth Reddy', rollNo: '23N81A66B0'),
    RosterStudent(name: 'N Pavan Krishna', rollNo: '23N81A6699'),
    RosterStudent(name: 'E Dhanush Goud', rollNo: '23N81A66C3'),
    RosterStudent(name: 'L Aro Krishna', rollNo: '23N81A6696'),
    RosterStudent(name: 'V Adithya', rollNo: '23N81A66C7'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Class Roster - CSE-A'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: roster.length,
        itemBuilder: (context, index) {
          return AnimatedListItem(
            index: index,
            child: Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: CircleAvatar(
                  child: Text(roster[index].name.substring(0, 1)),
                ),
                title: Text(roster[index].name, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('Roll No: ${roster[index].rollNo}'),
              ),
            ),
          );
        },
      ),
    );
  }
}

