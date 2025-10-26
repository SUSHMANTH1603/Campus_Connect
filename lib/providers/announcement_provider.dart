import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/notice.dart';

class AnnouncementProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  List<Notice> _notices = [];
  bool _isLoading = false;
  StreamSubscription? _noticesSubscription;

  List<Notice> get notices => _notices;
  bool get isLoading => _isLoading;

  AnnouncementProvider() {
    fetchNotices();
  }

  // Fetch notices in real-time
  void fetchNotices() {
    _isLoading = true;
    notifyListeners();

    _noticesSubscription?.cancel();
    _noticesSubscription = _firestore
        .collection('notices')
        .orderBy('date', descending: true)
        .snapshots()
        .listen((snapshot) {
      _notices = snapshot.docs.map((doc) => Notice.fromFirestore(doc)).toList();
      _isLoading = false;
      notifyListeners();
    });
  }

  // Add a new notice to Firestore
  Future<void> addNotice(Notice notice) async {
    try {
      await _firestore.collection('notices').add(notice.toFirestore());
    } catch (e) {
      // Handle potential errors, e.g., by showing a message to the user
      print(e);
    }
  }

  // Remove a notice from Firestore by its ID
  Future<void> removeNotice(String? noticeId) async {
    if (noticeId == null) return;
    try {
      await _firestore.collection('notices').doc(noticeId).delete();
    } catch (e) {
      print(e);
    }
  }

  @override
  void dispose() {
    _noticesSubscription?.cancel();
    super.dispose();
  }
}

