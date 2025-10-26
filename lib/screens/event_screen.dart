import 'package:flutter/material.dart';
import '../models/campus_event.dart';
import '../utils/app_colors.dart';
import '../widgets/animated_list_item.dart';
import '../widgets/event_widgets.dart';

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  // Mock data for campus events, now including the 'time' property
  static final List<CampusEvent> events = [
    CampusEvent(
      title: 'Guest Lecture on AI',
      description: 'A lecture by Dr. Alan Smith on the future of Artificial Intelligence.',
      date: DateTime.now().add(const Duration(days: 3)),
      time: '02:30 PM',
      location: 'Auditorium Hall',
      icon: Icons.mic_external_on_rounded,
    ),
    CampusEvent(
      title: 'Codefest 2024',
      description: '24-hour hackathon for all students. Exciting prizes to be won!',
      date: DateTime.now().add(const Duration(days: 10)),
      time: '09:00 AM',
      location: 'Computer Labs 1 & 2',
      icon: Icons.code_rounded,
    ),
    CampusEvent(
      title: 'Annual Sports Day',
      description: 'The much-awaited annual sports meet is back!',
      date: DateTime.now().add(const Duration(days: 15)),
      time: '08:00 AM',
      location: 'College Grounds',
      icon: Icons.sports_cricket_rounded,
    ),
    CampusEvent(
      title: 'Art & Photography Exhibition',
      description: 'Showcasing the creative talents of our students.',
      date: DateTime.now().add(const Duration(days: 22)),
      time: '11:00 AM',
      location: 'Exhibition Hall',
      icon: Icons.palette_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus Events'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16.0),
        itemCount: events.length,
        itemBuilder: (context, index) {
          return AnimatedListItem(
            index: index,
            child: EventTimelineCard(
              event: events[index],
              isFirst: index == 0,
              isLast: index == events.length - 1,
            ),
          );
        },
      ),
    );
  }
}

