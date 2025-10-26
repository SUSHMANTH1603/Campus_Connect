import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../screens/login_screen.dart';
import '../screens/main_hub_screen.dart'; // Import the new main hub

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    // Use context.watch to rebuild when the user state changes
    final authProvider = context.watch<AuthProvider>();

    // AnimatedSwitcher provides a smooth fade between login and home
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 500),
      child: authProvider.user == null
          ? const LoginScreen()
          : const MainHubScreen(), // This now directs to the new screen with bottom navigation
    );
  }
}

