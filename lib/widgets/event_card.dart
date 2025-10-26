import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/campus_event.dart';

class EventTimelineCard extends StatelessWidget {
  final CampusEvent event;
  final bool isFirst;
  final bool isLast;

  const EventTimelineCard({
    super.key,
    required this.event,
    this.isFirst = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildTimeline(context),
          Expanded(
            child: Card(
              margin: const EdgeInsets.fromLTRB(0, 8, 8, 8),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(event.title, style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(
                      event.description,
                      style: textTheme.bodyMedium,
                    ),
                    const Divider(height: 24),
                    _buildInfoRow(context, Icons.calendar_today, DateFormat.yMMMd().format(event.date)),
                    const SizedBox(height: 4),
                    _buildInfoRow(context, Icons.access_time_filled_rounded, event.time),
                    const SizedBox(height: 4),
                    _buildInfoRow(context, Icons.location_on, event.location),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeline(BuildContext context) {
    return SizedBox(
      width: 40,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            child: Container(
              width: 2,
              color: isFirst ? Colors.transparent : Theme.of(context).primaryColor,
            ),
          ),
          CircleAvatar(
            backgroundColor: Theme.of(context).primaryColor,
            child: Icon(event.icon, size: 20, color: Colors.white),
          ),
          Expanded(
            child: Container(
              width: 2,
              color: isLast ? Colors.transparent : Theme.of(context).primaryColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Theme.of(context).textTheme.bodySmall?.color),
        const SizedBox(width: 8),
        Text(text, style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}

