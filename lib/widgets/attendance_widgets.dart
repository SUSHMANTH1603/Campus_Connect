import 'package:flutter/material.dart';
import '../models/attendance_record.dart'; // Correctly import the model

// Widget for the overall attendance summary card
class AttendanceSummaryCard extends StatelessWidget {
  final List<AttendanceRecord> records;
  const AttendanceSummaryCard({super.key, required this.records});

  @override
  Widget build(BuildContext context) {
    final totalAttended = records.fold(0, (sum, item) => sum + item.attended);
    final totalConducted = records.fold(0, (sum, item) => sum + item.conducted);
    final overallPercentage = totalConducted > 0 ? (totalAttended / totalConducted) : 0.0;

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          children: [
            SizedBox(
              width: 80,
              height: 80,
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: overallPercentage),
                duration: const Duration(milliseconds: 1000),
                builder: (context, value, child) {
                  return CircularProgressIndicator(
                    value: value,
                    strokeWidth: 8,
                    backgroundColor: Theme.of(context).colorScheme.background,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      _getColorForPercentage(value),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Overall Attendance',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${(overallPercentage * 100).toStringAsFixed(1)}%',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: _getColorForPercentage(overallPercentage),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$totalAttended out of $totalConducted classes attended',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getColorForPercentage(double percentage) {
    if (percentage >= 0.75) return Colors.green.shade500;
    if (percentage >= 0.5) return Colors.orange.shade500;
    return Colors.red.shade500;
  }
}


// Widget for a single subject's attendance list item
class AttendanceListItem extends StatelessWidget {
  final AttendanceRecord record;
  const AttendanceListItem({super.key, required this.record});

  @override
  Widget build(BuildContext context) {
    final percentage = record.percentage;

    return Card(
      margin: const EdgeInsets.only(bottom: 12.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    record.subject,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(
                  '${(percentage * 100).toStringAsFixed(1)}%',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: record.color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: percentage,
                      minHeight: 8,
                      backgroundColor: Theme.of(context).colorScheme.background,
                      valueColor: AlwaysStoppedAnimation<Color>(record.color),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '${record.attended}/${record.conducted}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

