import 'package:flutter/material.dart';
import '../models/timetable_entry.dart';
import '../utils/app_colors.dart';
import '../widgets/animated_list_item.dart';
import '../widgets/timetable_widgets.dart';

class TimetableScreen extends StatefulWidget {
  const TimetableScreen({super.key});

  @override
  _TimetableScreenState createState() => _TimetableScreenState();
}

class _TimetableScreenState extends State<TimetableScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  static final Map<String, List<TimetableEntry>> schedule = {
    'Mon': [
      TimetableEntry(subject: 'Data Structures', time: '09:00 AM - 10:00 AM', location: 'Room 301', faculty: 'Dr. Evelyn Reed', color: AppColors.contentColorBlue),
      TimetableEntry(subject: 'Algorithms', time: '10:00 AM - 11:00 AM', location: 'Room 302', faculty: 'Dr. Alan Smith', color: AppColors.contentColorGreen),
      TimetableEntry(subject: 'Database Systems', time: '11:00 AM - 12:00 PM', location: 'Lab 5', faculty: 'Prof. Maria Garcia', color: AppColors.contentColorOrange),
    ],
    'Tue': [
      TimetableEntry(subject: 'Operating Systems', time: '09:00 AM - 10:00 AM', location: 'Room 401', faculty: 'Dr. John Carter', color: AppColors.contentColorRed),
      TimetableEntry(subject: 'Computer Networks', time: '10:00 AM - 11:00 AM', location: 'Room 402', faculty: 'Prof. Susan Bones', color: AppColors.contentColorCyan),
    ],
    'Wed': [
      TimetableEntry(subject: 'Data Structures', time: '09:00 AM - 10:00 AM', location: 'Room 301', faculty: 'Dr. Evelyn Reed', color: AppColors.contentColorBlue),
      TimetableEntry(subject: 'Software Engineering', time: '11:00 AM - 12:00 PM', location: 'Room 501', faculty: 'Prof. Robert King', color: AppColors.contentColorPink),
    ],
    'Thu': [
      TimetableEntry(subject: 'Operating Systems', time: '09:00 AM - 10:00 AM', location: 'Room 401', faculty: 'Dr. John Carter', color: AppColors.contentColorRed),
      TimetableEntry(subject: 'Algorithms', time: '10:00 AM - 11:00 AM', location: 'Room 302', faculty: 'Dr. Alan Smith', color: AppColors.contentColorGreen),
    ],
    'Fri': [
      TimetableEntry(subject: 'Database Systems', time: '11:00 AM - 12:00 PM', location: 'Lab 5', faculty: 'Prof. Maria Garcia', color: AppColors.contentColorOrange),
      TimetableEntry(subject: 'Computer Networks', time: '01:00 PM - 02:00 PM', location: 'Room 402', faculty: 'Prof. Susan Bones', color: AppColors.contentColorCyan),
    ],
    'Sat': [],
    'Sun': [],
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: schedule.keys.length, vsync: this);
    int todayIndex = DateTime.now().weekday - 1;
    if (todayIndex >= 0 && todayIndex < schedule.keys.length) {
      _tabController.index = todayIndex;
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Timetable'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          // **THE FIX:** Using correct colors for the tab bar
          indicatorColor: Colors.white,
          indicatorWeight: 4.0,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white.withOpacity(0.7),
          tabs: schedule.keys.map((day) => Tab(text: day)).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: schedule.values.map((daySchedule) {
          if (daySchedule.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.weekend_outlined, size: 60, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('No classes scheduled.', style: TextStyle(fontSize: 18, color: Colors.grey)),
                ],
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: daySchedule.length,
            itemBuilder: (context, index) {
              return AnimatedListItem(
                index: index,
                child: TimetableCard(entry: daySchedule[index]),
              );
            },
          );
        }).toList(),
      ),
    );
  }
}

