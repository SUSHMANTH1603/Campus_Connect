import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../utils/app_colors.dart';
import '../models/app_user.dart';
import 'attendance_screen.dart';
import 'fee_payment_screen.dart';
import 'exam_performance_screen.dart';

// A placeholder screen for features that are not yet built
class PlaceholderScreen extends StatelessWidget {
  final String title;
  const PlaceholderScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Text('$title screen is under construction.'),
      ),
    );
  }
}


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<AuthProvider>(context).user;

    if (user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // The Scaffold and AppBar have been removed.
    // This is now the content for the 'Profile' tab.
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildProfileHeader(context, user),
        const SizedBox(height: 24),
        _buildProfileGridItem(
            context,
            icon: Icons.pie_chart_outline_rounded,
            title: 'Attendance',
            subtitle: 'Overall %: 84.00',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AttendanceScreen()))
        ),
        _buildProfileGridItem(
            context,
            icon: Icons.assessment_outlined,
            title: 'Exams',
            subtitle: 'CGPA: NA',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ExamPerformanceScreen()))
        ),
        _buildProfileGridItem(
            context,
            icon: Icons.account_balance_wallet_outlined,
            title: 'Fee Payments',
            subtitle: 'Due: INR 40,000',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const FeePaymentScreen()))
        ),
        _buildProfileGridItem(
            context,
            icon: Icons.receipt_long_outlined,
            title: 'Transactions',
            subtitle: 'View',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const PlaceholderScreen(title: 'Transactions')))
        ),
      ],
    );
  }

  Widget _buildProfileHeader(BuildContext context, AppUser user) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: AppColors.primary,
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: Colors.white,
              child: Text(user.name.substring(0, 1), style: const TextStyle(fontSize: 22, color: AppColors.primary, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(user.name.toUpperCase(), style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.white)),
                Text('ID: ${user.rollNo}', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white70)),
              ],
            ),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileGridItem(BuildContext context, {required IconData icon, required String title, required String subtitle, required VoidCallback onTap}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary, size: 28),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}

