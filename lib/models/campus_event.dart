import 'package:flutter/material.dart';

class CampusEvent {
  final String title;
  final String description;
  final DateTime date;
  final String time;
  final String location;
  final IconData icon;

  CampusEvent({
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    required this.location,
    required this.icon,
  });
}

