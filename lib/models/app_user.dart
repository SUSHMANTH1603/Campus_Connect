import 'package:cloud_firestore/cloud_firestore.dart';

enum UserRole { student, faculty, unknown }

class AppUser {
  final String uid;
  final String name;
  final String email;
  final UserRole role;
  final String? rollNo; // Nullable for faculty
  final String? facultyId; // Nullable for students

  AppUser({
    required this.uid,
    required this.name,
    required this.email,
    required this.role,
    this.rollNo,
    this.facultyId,
  });

  // Factory constructor to create a user from a Firestore document
  factory AppUser.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return AppUser(
      uid: doc.id,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      rollNo: data['rollNo'],
      facultyId: data['facultyId'],
      role: (data['role'] == 'student') ? UserRole.student : UserRole.faculty,
    );
  }
}

