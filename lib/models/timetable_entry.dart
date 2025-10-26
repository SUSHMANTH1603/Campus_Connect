import 'package:flutter/material.dart';

class TimetableEntry {
  final String subject;
  final String time;
  final String location;
  final String faculty;
  final Color color;

  TimetableEntry({
    required this.subject,
    required this.time,
    required this.location,
    required this.faculty,
    required this.color,
  });
}

