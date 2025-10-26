import 'package:flutter/material.dart';
import '../models/course.dart';
import '../utils/app_colors.dart';
import '../widgets/animated_list_item.dart';
import '../widgets/lms_widgets.dart';

class LmsScreen extends StatelessWidget {
  const LmsScreen({super.key});

  // Mock data for LMS courses with updated instructor names
  static final List<Course> courses = [
    Course(name: 'Data Structures & Algorithms', instructor: 'Sphoorthy', progress: 0.75, icon: Icons.schema, color: AppColors.contentColorBlue),
    Course(name: 'Advanced Web Development', instructor: 'Priyanka', progress: 0.40, icon: Icons.web, color: AppColors.contentColorOrange),
    Course(name: 'Mobile App Engineering', instructor: 'Indumathi', progress: 0.90, icon: Icons.phone_android, color: AppColors.contentColorGreen),
    Course(name: 'Database Management Systems', instructor: 'Ayazuddin', progress: 0.65, icon: Icons.storage, color: AppColors.contentColorRed),
    Course(name: 'Advanced Theory of Computation', instructor: 'Suresh PM', progress: 0.25, icon: Icons.gesture, color: AppColors.contentColorCyan),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LMS'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: courses.length,
        itemBuilder: (context, index) {
          return AnimatedListItem(
            index: index,
            child: CourseCard(course: courses[index]),
          );
        },
      ),
    );
  }
}

