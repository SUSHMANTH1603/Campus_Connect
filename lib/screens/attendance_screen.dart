import 'package:flutter/material.dart';
import '../models/attendance_record.dart';
import '../utils/app_colors.dart';
import '../widgets/animated_list_item.dart';
import '../widgets/attendance_widgets.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  // Updated mock data for more realistic percentages
  static final List<AttendanceRecord> attendanceData = [
    AttendanceRecord(subject: 'Data Structures', attended: 38, conducted: 40, color: AppColors.contentColorBlue),
    AttendanceRecord(subject: 'Algorithms', attended: 35, conducted: 42, color: AppColors.contentColorGreen),
    AttendanceRecord(subject: 'Database Systems', attended: 30, conducted: 40, color: AppColors.contentColorOrange),
    AttendanceRecord(subject: 'Operating Systems', attended: 25, conducted: 41, color: AppColors.contentColorRed),
    AttendanceRecord(subject: 'Computer Networks', attended: 40, conducted: 42, color: AppColors.contentColorCyan),
    AttendanceRecord(subject: 'Software Engineering', attended: 39, conducted: 40, color: AppColors.contentColorPink),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AttendanceSummaryCard(records: attendanceData),
            const SizedBox(height: 24),
            Text(
              'Subject-wise Details',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: attendanceData.length,
              itemBuilder: (context, index) {
                return AnimatedListItem(
                  index: index,
                  child: AttendanceListItem(record: attendanceData[index]),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

