import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/app_user.dart';
import '../providers/auth_provider.dart';
import '../utils/app_colors.dart';
import 'attendance_screen.dart';
import 'event_screen.dart';
import 'clubs_screen.dart';
import 'fee_payment_screen.dart';
import 'timetable_screen.dart';
import 'academic_calendar_screen.dart';
import 'feedback_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<AuthProvider>(context).user;

    if (user == null) {
      return const Center(child: CircularProgressIndicator());
    }

    // The Scaffold and AppBar have been removed.
    // This widget is now just the content for the 'Home' tab.
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildWelcomeCard(context, user),
        const SizedBox(height: 24),
        _buildSectionHeader(context, 'Essentials'),
        const SizedBox(height: 16),
        _buildEssentialsGrid(context),
        const SizedBox(height: 24),
        _buildSectionHeader(context, 'Tools'),
        const SizedBox(height: 16),
        _buildToolsGrid(context),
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
            const SizedBox(height: 16),
            const Divider(),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('View Schedule', style: TextStyle(fontWeight: FontWeight.bold)),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const TimetableScreen())),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildEssentialsGrid(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _InfoTile(
                color: AppColors.tileGreen,
                icon: Icons.check_circle_outline,
                iconColor: AppColors.tileGreenIcon,
                title: 'Attendance',
                subtitle: '84.00 %',
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AttendanceScreen())),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _InfoTile(
                color: AppColors.tilePink,
                icon: Icons.payment_outlined,
                iconColor: AppColors.tilePinkIcon,
                title: 'Fee Payments',
                subtitle: 'INR 40,000',
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const FeePaymentScreen())),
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
                color: AppColors.tileLightBlue,
                icon: Icons.people_outline,
                iconColor: AppColors.tileLightBlueIcon,
                title: 'Campus Clubs',
                subtitle: 'Join Now',
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ClubsScreen())),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildToolsGrid(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _InfoTile(
            color: AppColors.tilePurple,
            icon: Icons.calendar_today_outlined,
            iconColor: AppColors.tilePurpleIcon,
            title: 'Calendar',
            subtitle: 'Academic',
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AcademicCalendarScreen())),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _InfoTile(
            color: AppColors.tilePink,
            icon: Icons.star_outline_rounded,
            iconColor: AppColors.tilePinkIcon,
            title: 'Feedbacks',
            subtitle: 'Give Now',
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const FeedbackScreen())),
          ),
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

