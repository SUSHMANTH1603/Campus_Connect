import 'package:flutter/material.dart';

class Course {
  final String name;
  final String instructor;
  final double progress;
  final IconData icon;
  final Color color;

  Course({
    required this.name,
    required this.instructor,
    required this.progress,
    required this.icon,
    required this.color,
  });
}

