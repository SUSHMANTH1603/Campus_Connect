import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/notice.dart';
import '../models/app_user.dart';
import '../providers/announcement_provider.dart';
import '../providers/auth_provider.dart';
import '../utils/app_colors.dart';
import 'add_announcement_screen.dart';

class NoticeBoardScreen extends StatefulWidget {
  const NoticeBoardScreen({super.key});

  @override
  _NoticeBoardScreenState createState() => _NoticeBoardScreenState();
}

class _NoticeBoardScreenState extends State<NoticeBoardScreen> {
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<AuthProvider>(context).user;
    final announcementProvider = Provider.of<AnnouncementProvider>(context);

    final filteredNotices = _selectedCategory == 'All'
        ? announcementProvider.notices
        : announcementProvider.notices
        .where((n) => n.category == _selectedCategory)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Digital Notice Board'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          _buildFilterChips(),
          Expanded(
            child: announcementProvider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : filteredNotices.isEmpty
                ? const Center(child: Text('No notices in this category.'))
                : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: filteredNotices.length,
              itemBuilder: (context, index) {
                return _NoticeCard(
                  notice: filteredNotices[index],
                  userRole: user?.role,
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: user?.role == UserRole.faculty
          ? FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(MaterialPageRoute(
              builder: (_) => const AddAnnouncementScreen()));
        },
        child: const Icon(Icons.add),
        tooltip: 'Add Announcement',
      )
          : null,
    );
  }

  Widget _buildFilterChips() {
    final categories = ['All', 'General', 'Academics', 'Opportunities', 'Events'];
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: SizedBox(
        height: 40,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: categories.map((category) {
            return Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: ChoiceChip(
                label: Text(category),
                selected: _selectedCategory == category,
                onSelected: (selected) {
                  if (selected) {
                    setState(() {
                      _selectedCategory = category;
                    });
                  }
                },
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _NoticeCard extends StatelessWidget {
  final Notice notice;
  final UserRole? userRole;
  const _NoticeCard({required this.notice, this.userRole});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  child: Text(notice.author.isNotEmpty ? notice.author.substring(0, 1) : '?'),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(notice.author,
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge
                              ?.copyWith(fontWeight: FontWeight.bold)),
                      Text(DateFormat.yMMMd().add_jm().format(notice.date),
                          style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
                if (userRole == UserRole.faculty)
                  IconButton(
                    icon:
                    const Icon(Icons.delete_outline, color: Colors.redAccent),
                    onPressed: () {
                      Provider.of<AnnouncementProvider>(context, listen: false)
                          .removeNotice(notice.id);
                    },
                  )
              ],
            ),
            const Divider(height: 24),
            Text(notice.title,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(notice.content),
          ],
        ),
      ),
    );
  }
}

