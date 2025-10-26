import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class ActiveDevicesScreen extends StatelessWidget {
  const ActiveDevicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Active Devices'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'This screen will show a list of all devices where you are currently logged in.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

