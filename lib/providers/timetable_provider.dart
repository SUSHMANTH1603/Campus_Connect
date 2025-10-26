import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/faculty_timetable_entry.dart';
import '../utils/app_colors.dart';

class TimetableProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  Map<String, List<FacultyTimetableEntry>> _schedule = {};
  bool _isLoading = false;

  Map<String, List<FacultyTimetableEntry>> get schedule => _schedule;
  bool get isLoading => _isLoading;

  Future<void> fetchFacultySchedule(String facultyName) async {
    _isLoading = true;
    notifyListeners();

    // This map will hold the schedule for each day of the week.
    final Map<String, List<FacultyTimetableEntry>> tempSchedule = {
      'Monday': [], 'Tuesday': [], 'Wednesday': [], 'Thursday': [], 'Friday': [], 'Saturday': [],
    };

    try {
      // This query searches the master_timetable for an EXACT match on the faculty's name.
      final querySnapshot = await _firestore
          .collection('master_timetable')
          .where('facultyName', isEqualTo: facultyName)
          .get();

      // Loop through all the found class documents
      for (var doc in querySnapshot.docs) {
        final data = doc.data();
        final entry = FacultyTimetableEntry(
          subject: data['subject'] ?? 'No Subject',
          time: data['time'] ?? 'N/A',
          location: data['location'] ?? 'N/A',
          className: data['className'] ?? 'N/A',
          color: _getColorForSubject(data['subject']), // Assigns a color
        );

        // Add the class to the correct day in our schedule map
        final day = data['day'] as String?;
        if (day != null && tempSchedule.containsKey(day)) {
          tempSchedule[day]!.add(entry);
        }
      }
      _schedule = tempSchedule;
    } catch (e) {
      print("Error fetching schedule: $e");
    }

    _isLoading = false;
    notifyListeners();
  }

  // This helper function gives each subject a unique color
  Color _getColorForSubject(String subject) {
    final hash = subject.hashCode;
    final index = hash % AppColors.contentColors.length;
    return AppColors.contentColors[index];
  }
}

