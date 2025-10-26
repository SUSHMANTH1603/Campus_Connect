import 'package:flutter/material.dart';

class AttendanceRecord {
  final String subject;
  final int attended;
  final int conducted;
  final Color color;

  AttendanceRecord({
    required this.subject,
    required this.attended,
    required this.conducted,
    required this.color,
  });

  // A helper getter to calculate the percentage
  double get percentage => conducted > 0 ? attended / conducted : 0.0;
}

