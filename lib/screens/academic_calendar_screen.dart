import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/animated_list_item.dart';

class AcademicCalendarScreen extends StatelessWidget {
  const AcademicCalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock Data for Academic Calendar
    final List<Map<String, String>> calendarEvents = [
      {'type': 'Classroom', 'event': '1st spell of instructions', 'date': 'June 30, 2025 - August 23, 2025'},
      {'type': 'Classroom', 'event': 'MID-I', 'date': 'August 25, 2025 - August 30, 2025'},
      {'type': 'Classroom', 'event': '2nd spell of instructions', 'date': 'September 01, 2025 - November 01, 2025'},
      {'type': 'Holiday', 'event': 'Dussehra Holidays', 'date': 'September 29, 2025 - October 04, 2025'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Academic Calendar'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: calendarEvents.length,
        itemBuilder: (context, index) {
          final item = calendarEvents[index];
          return AnimatedListItem(
            index: index,
            child: Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item['type']!, style: Theme.of(context).textTheme.bodySmall),
                    const SizedBox(height: 4),
                    Text(item['event']!, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Chip(label: Text(item['date']!)),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
