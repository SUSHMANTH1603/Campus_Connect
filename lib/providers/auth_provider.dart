import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/app_user.dart';

class AuthProvider with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  AppUser? _user;
  bool _isLoading = false;

  AppUser? get user => _user;
  bool get isLoading => _isLoading;

  AuthProvider() {
    _auth.authStateChanges().listen(_onAuthStateChanged);
  }

  Future<void> _onAuthStateChanged(User? firebaseUser) async {
    if (firebaseUser == null) {
      _user = null;
    } else {
      DocumentSnapshot studentDoc = await _firestore.collection('students').doc(firebaseUser.uid).get();
      if (studentDoc.exists) {
        _user = AppUser.fromFirestore(studentDoc);
      } else {
        DocumentSnapshot facultyDoc = await _firestore.collection('faculty').doc(firebaseUser.uid).get();
        if (facultyDoc.exists) {
          _user = AppUser.fromFirestore(facultyDoc);
        } else {
          _user = null;
        }
      }
    }
    notifyListeners();
  }

  Future<Map<String, String>?> checkEmailExists(String email) async {
    _isLoading = true;
    notifyListeners();

    try {
      var studentQuery = await _firestore.collection('students').where('email', isEqualTo: email).limit(1).get();
      if (studentQuery.docs.isNotEmpty) {
        var data = studentQuery.docs.first.data();
        return {
          'name': data['name'] ?? 'No Name',
          'id': data['rollNo'] ?? 'No ID',
          'role': 'student'
        };
      }

      var facultyQuery = await _firestore.collection('faculty').where('email', isEqualTo: email).limit(1).get();
      if (facultyQuery.docs.isNotEmpty) {
        var data = facultyQuery.docs.first.data();
        return {
          'name': data['name'] ?? 'No Name',
          'id': data['facultyId'] ?? 'No ID',
          'role': 'faculty'
        };
      }

      return null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String?> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // NEW: Method to change the user's password
  Future<String?> changePassword(String currentPassword, String newPassword) async {
    User? currentUser = _auth.currentUser;
    if (currentUser == null || currentUser.email == null) {
      return "No user is currently signed in.";
    }

    // Re-authenticate the user to ensure they know their current password
    AuthCredential credential = EmailAuthProvider.credential(
      email: currentUser.email!,
      password: currentPassword,
    );

    try {
      await currentUser.reauthenticateWithCredential(credential);
      // If re-authentication is successful, update the password
      await currentUser.updatePassword(newPassword);
      return null; // Success
    } on FirebaseAuthException catch (e) {
      // Handle errors like wrong password
      return e.message;
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
    _user = null;
    notifyListeners();
  }
}

