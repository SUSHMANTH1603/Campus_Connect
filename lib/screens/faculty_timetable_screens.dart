import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/faculty_timetable_entry.dart';
import '../providers/auth_provider.dart';
import '../providers/timetable_provider.dart';
import '../utils/app_colors.dart';
import '../widgets/animated_list_item.dart';

class FacultyTimetableScreen extends StatefulWidget {
  const FacultyTimetableScreen({super.key});

  @override
  _FacultyTimetableScreenState createState() => _FacultyTimetableScreenState();
}

class _FacultyTimetableScreenState extends State<FacultyTimetableScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
    // Auto-select today's tab (Monday = 0, Saturday = 5)
    int todayIndex = DateTime.now().weekday - 1;
    if (todayIndex >= 0 && todayIndex < 6) {
      _tabController.index = todayIndex;
    }

    // This ensures the data fetch happens after the screen is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      if (authProvider.user != null) {
        // We get the logged-in user's name...
        final facultyName = authProvider.user!.name;

        // ...and pass it to the provider to fetch the schedule.
        Provider.of<TimetableProvider>(context, listen: false)
            .fetchFacultySchedule(facultyName);
      }
    });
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
        title: const Text('My Schedule'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          indicatorColor: Colors.white,
          indicatorWeight: 4.0,
          tabs: const [
            Tab(text: 'Mon'),
            Tab(text: 'Tue'),
            Tab(text: 'Wed'),
            Tab(text: 'Thu'),
            Tab(text: 'Fri'),
            Tab(text: 'Sat'),
          ],
        ),
      ),
      body: Consumer<TimetableProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final weekDays = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'];

          return TabBarView(
            controller: _tabController,
            children: weekDays.map((day) {
              final daySchedule = provider.schedule[day] ?? [];
              if (daySchedule.isEmpty) {
                return const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.event_busy_rounded, size: 60, color: Colors.grey),
                      SizedBox(height: 16),
                      Text('No classes scheduled for this day.', style: TextStyle(fontSize: 18, color: Colors.grey)),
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
                    child: _FacultyScheduleCard(entry: daySchedule[index]),
                  );
                },
              );
            }).toList(),
          );
        },
      ),
    );
  }
}

class _FacultyScheduleCard extends StatelessWidget {
  final FacultyTimetableEntry entry;
  const _FacultyScheduleCard({required this.entry});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              entry.subject,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: entry.color,
              ),
            ),
            const SizedBox(height: 8),
            Chip(
              label: Text(entry.className),
              backgroundColor: entry.color.withOpacity(0.1),
              side: BorderSide.none,
            ),
            const Divider(height: 24),
            _buildInfoRow(context, Icons.schedule_rounded, entry.time),
            const SizedBox(height: 4),
            _buildInfoRow(context, Icons.location_on_rounded, entry.location),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Theme.of(context).textTheme.bodySmall?.color),
        const SizedBox(width: 8),
        Text(text, style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}

