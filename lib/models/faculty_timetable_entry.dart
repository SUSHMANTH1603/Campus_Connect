import 'package:flutter/material.dart';

class FacultyTimetableEntry {
  final String subject;
  final String time;
  final String location;
  final String className;
  final Color color;

  FacultyTimetableEntry({
    required this.subject,
    required this.time,
    required this.location,
    required this.className,
    required this.color,
  });
}

