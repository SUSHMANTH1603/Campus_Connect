import 'package:cloud_firestore/cloud_firestore.dart';

class Notice {
  final String? id; // Can be null when creating a new notice
  final String author;
  final String title;
  final String content;
  final String category;
  final DateTime date;

  Notice({
    this.id,
    required this.author,
    required this.title,
    required this.content,
    required this.category,
    required this.date,
  });

  // Factory to create a Notice from a Firestore document
  factory Notice.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Notice(
      id: doc.id,
      author: data['author'] ?? '',
      title: data['title'] ?? '',
      content: data['content'] ?? '',
      category: data['category'] ?? 'General',
      date: (data['date'] as Timestamp).toDate(),
    );
  }

  // Method to convert a Notice object to a map for Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'author': author,
      'title': title,
      'content': content,
      'category': category,
      'date': Timestamp.fromDate(date),
    };
  }
}

