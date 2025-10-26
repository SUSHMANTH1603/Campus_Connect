import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/app_user.dart';
import '../providers/auth_provider.dart';
import '../utils/app_colors.dart';
import 'faculty_timetable_screens.dart';
import 'gradebook_screen.dart';
import 'class_roster_screen.dart';
import 'leave_request_screen.dart';
import 'event_screen.dart';
import 'notice_board_screen.dart';

class FacultyHomeScreen extends StatelessWidget {
  const FacultyHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<AuthProvider>(context).user;

    if (user == null) {
      return const Center(child: CircularProgressIndicator());
    }

    // The Scaffold and AppBar have been removed.
    // This widget is now just the content for the faculty's main view.
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildWelcomeCard(context, user),
        const SizedBox(height: 24),
        _buildSectionHeader(context, 'Dashboard'),
        const SizedBox(height: 16),
        _buildFacultyGrid(context),
      ],
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Text(
      title.toUpperCase(),
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
        fontWeight: FontWeight.bold,
        color: Theme.of(context).textTheme.bodySmall?.color,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildWelcomeCard(BuildContext context, AppUser user) {
    String greeting() {
      final hour = DateTime.now().hour;
      if (hour < 12) return 'Good Morning';
      if (hour < 17) return 'Good Afternoon';
      return 'Good Evening';
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hi ${user.name},',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text('${greeting()}, ${DateFormat('EEEE, dd MMMM').format(DateTime.now())}'),
          ],
        ),
      ),
    );
  }

  Widget _buildFacultyGrid(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _InfoTile(
                color: AppColors.tilePurple,
                icon: Icons.calendar_today_outlined,
                iconColor: AppColors.tilePurpleIcon,
                title: 'My Schedule',
                subtitle: 'View today\'s classes',
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const FacultyTimetableScreen())),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _InfoTile(
                color: AppColors.tileGreen,
                icon: Icons.grading_rounded,
                iconColor: AppColors.tileGreenIcon,
                title: 'Gradebook',
                subtitle: 'Manage student grades',
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const GradebookScreen())),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _InfoTile(
                color: AppColors.tileLightBlue,
                icon: Icons.groups_rounded,
                iconColor: AppColors.tileLightBlueIcon,
                title: 'Class Roster',
                subtitle: 'View student list',
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ClassRosterScreen())),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _InfoTile(
                color: AppColors.tilePink,
                icon: Icons.edit_calendar_rounded,
                iconColor: AppColors.tilePinkIcon,
                title: 'Leave Requests',
                subtitle: 'Approve or deny',
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const LeaveRequestScreen())),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _InfoTile(
                color: AppColors.tilePurple,
                icon: Icons.event_outlined,
                iconColor: AppColors.tilePurpleIcon,
                title: 'Campus Events',
                subtitle: 'View All',
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const EventsScreen())),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _InfoTile(
                color: AppColors.tileOrange,
                icon: Icons.campaign_outlined,
                iconColor: AppColors.tileOrangeIcon,
                title: 'Announcements',
                subtitle: 'Post & View Notices',
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const NoticeBoardScreen())),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _InfoTile extends StatelessWidget {
  final Color color;
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _InfoTile({
    required this.color,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: iconColor, size: 28),
            const SizedBox(height: 12),
            Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onBackground.withOpacity(0.8))),
            const SizedBox(height: 4),
            Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

