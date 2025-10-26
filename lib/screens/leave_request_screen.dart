import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/leave_request.dart';
import '../utils/app_colors.dart';
import '../widgets/animated_list_item.dart';

class LeaveRequestScreen extends StatelessWidget {
  const LeaveRequestScreen({super.key});

  static final List<LeaveRequest> requests = [
    LeaveRequest(studentName: 'Ravi Kumar', rollNo: '12345', fromDate: DateTime.now().add(const Duration(days: 2)), toDate: DateTime.now().add(const Duration(days: 3)), reason: 'Family function.'),
    LeaveRequest(studentName: 'Priya Sharma', rollNo: '12346', fromDate: DateTime.now().add(const Duration(days: 5)), toDate: DateTime.now().add(const Duration(days: 5)), reason: 'Medical appointment.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Leave Requests'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: requests.length,
        itemBuilder: (context, index) {
          return AnimatedListItem(
            index: index,
            child: _LeaveRequestCard(request: requests[index]),
          );
        },
      ),
    );
  }
}

class _LeaveRequestCard extends StatelessWidget {
  final LeaveRequest request;
  const _LeaveRequestCard({required this.request});

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat.yMMMd();
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(request.studentName, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            Text('Roll No: ${request.rollNo}', style: Theme.of(context).textTheme.bodySmall),
            const Divider(height: 24),
            Text('Reason: ${request.reason}', style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 8),
            Text('From: ${dateFormat.format(request.fromDate)}  |  To: ${dateFormat.format(request.toDate)}'),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {},
                  child: const Text('DENY', style: TextStyle(color: AppColors.contentColorRed)),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.contentColorGreen),
                  child: const Text('APPROVE'),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

