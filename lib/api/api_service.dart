import '../models/announcement.dart';
import '../models/campus_event.dart';
import 'package:flutter/material.dart';

class ApiService {
  Future<List<Announcement>> fetchAnnouncements() async {
    await Future.delayed(const Duration(seconds: 2));
    return [
      Announcement(
        id: '1',
        title: 'Mid-term Exams Schedule',
        content: 'The schedule for the upcoming mid-term exams has been posted on the portal.',
        date: DateTime.now().subtract(const Duration(days: 1)),
        author: 'Exam Department',
      ),
      Announcement(
        id: '2',
        title: 'Annual Sports Day Postponed',
        content: 'Due to weather conditions, the Annual Sports Day has been postponed to next Friday.',
        date: DateTime.now().subtract(const Duration(hours: 5)),
        author: 'Sports Committee',
      ),
    ];
  }

  Future<List<CampusEvent>> fetchEvents() async {
    await Future.delayed(const Duration(seconds: 1));
    return [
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
    ];
  }
}

