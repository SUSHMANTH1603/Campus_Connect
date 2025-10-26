import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class FeedbackScreen extends StatelessWidget {
  const FeedbackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Feedbacks'),
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'ACTIVE'),
              Tab(text: 'SUBMITTED'),
            ],
            indicatorColor: Colors.white,
          ),
        ),
        body: TabBarView(
          children: [
            _buildEmptyState(),
            _buildEmptyState(isSubmitted: true),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState({bool isSubmitted = false}) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inbox_rounded, size: 80, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text(
            isSubmitted ? 'No feedback submitted' : 'No feedback available',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(
            isSubmitted ? 'Your submitted feedbacks will appear here.' : 'Faculty Feedbacks will appear here when created.',
            style: const TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
