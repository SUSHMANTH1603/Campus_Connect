import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_user.dart';
import '../providers/auth_provider.dart';
import '../screens/active_devices_screen.dart';
import '../screens/reset_password_screen.dart';
import '../screens/help_desk_screen.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<AuthProvider>(context).user;

    if (user == null) return const Drawer();

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          _buildDrawerHeader(context, user),
          _buildDrawerItem(
            context,
            icon: Icons.phonelink_ring_rounded,
            title: 'Active Devices',
            onTap: () {
              Navigator.pop(context); // Close drawer before navigating
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ActiveDevicesScreen()));
            },
          ),
          _buildDrawerItem(
            context,
            icon: Icons.lock_reset_rounded,
            title: 'Reset Password',
            onTap: () {
              Navigator.pop(context);
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ResetPasswordScreen()));
            },
          ),
          _buildDrawerItem(
            context,
            icon: Icons.help_outline_rounded,
            title: 'Help Desk',
            onTap: () {
              Navigator.pop(context);
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const HelpDeskScreen()));
            },
          ),
          const Divider(height: 32),
          _buildDrawerItem(
            context,
            icon: Icons.logout_rounded,
            title: 'Logout',
            onTap: () {
              Navigator.of(context).pop();
              Provider.of<AuthProvider>(context, listen: false).logout();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerHeader(BuildContext context, AppUser user) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 32,
            backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
            child: Text(
              user.name.isNotEmpty ? user.name.substring(0, 1) : 'U',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            user.name,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            'ID: ${user.rollNo ?? user.facultyId ?? 'N/A'}',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(BuildContext context, {required IconData icon, required String title, required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title, style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
      onTap: onTap,
      dense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20.0),
    );
  }
}

