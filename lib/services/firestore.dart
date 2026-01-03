import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class FirestoreService {
  /// 🔥 reference to notes collection
  final CollectionReference notes =
  FirebaseFirestore.instance.collection('notes');

  /// =========================
  /// GET NOTES STREAM
  /// =========================
  Stream<QuerySnapshot> getNotesStream() {
    return notes
        .orderBy('timestamp', descending: true)
        .snapshots();
  }

  /// =========================
  /// ADD NOTE (DEFAULT = GLASS)
  /// =========================
  Future<void> addNote(String title, String description) {
    return notes.add({
      'title': title,
      'description': description,
      'color': null, // 👈 default (glass background)
      'timestamp': Timestamp.now(),
    });
  }

  /// =========================
  /// UPDATE NOTE TEXT
  /// =========================
  Future<void> updateNote(String docId,
      String title,
      String description,) {
    return notes.doc(docId).update({
      'title': title,
      'description': description,
      'timestamp': Timestamp.now(),
    });
  }

  /// =========================
  /// UPDATE NOTE COLOR
  /// =========================
  Future<void> updateNoteColor(String docId,
      Color? color,) {
    return notes.doc(docId).update({
      'color': color?.value, // ruhet si int
    });
  }

  /// =========================
  /// DELETE NOTE
  /// =========================
  Future<void> deleteNote(String docId) {
    return notes.doc(docId).delete();
  }
}