import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:notes_app/model/note_model/note_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<List<Note>> getNotes() {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return Stream.value([]);

    return _db
        .collection('NOTES')
        .where('user_id', isEqualTo: userId)
        .orderBy('created_at', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map(Note.fromFirestore).toList());
  }

  Future<void> addNote({required String title, required String content}) async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in. Cannot add note.');

    await _db.collection('NOTES').add({
      'title': title.trim(),
      'content': content.trim(),
      'user_id': userId,
      'created_at': Timestamp.now(),
    });
  }

  Future<void> updateNote({
    required String id,
    required String title,
    required String content,
  }) async {
    await _db.collection('NOTES').doc(id).update({
      'title': title.trim(),
      'content': content.trim(),
      'updated_at': Timestamp.now(),
    });
  }

  Future<void> deleteNote({required String id}) async {
    await _db.collection('NOTES').doc(id).delete();
  }
}
