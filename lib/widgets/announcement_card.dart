import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/notice.dart';
import '../models/app_user.dart';
import '../providers/announcement_provider.dart';

class AnnouncementCard extends StatelessWidget {
  final Notice notice;
  final UserRole userRole;

  const AnnouncementCard({
    super.key,
    required this.notice,
    required this.userRole,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              notice.title,
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              notice.content,
              style: textTheme.bodyLarge?.copyWith(height: 1.5),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'By: ${notice.author}',
                      style: textTheme.bodySmall?.copyWith(fontStyle: FontStyle.italic),
                    ),
                    Text(
                      DateFormat.yMMMd().add_jm().format(notice.date),
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
                if (userRole == UserRole.faculty)
                  IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                    onPressed: () {
                      Provider.of<AnnouncementProvider>(context, listen: false)
                          .removeNotice(notice.id);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Announcement removed'), backgroundColor: Colors.red),
                      );
                    },
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

