import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:notes_app/model/note_model/note_model.dart';
import 'package:notes_app/services/firestore_service.dart';

class NoteProvider extends ChangeNotifier {
  NoteProvider(this._firestore) {
    _authSub = FirebaseAuth.instance
        .authStateChanges()
        .listen((_) => _attachNotesStream());
  }

  final FirestoreService _firestore;
  StreamSubscription<List<Note>>? _notesSub;
  StreamSubscription<User?>? _authSub;

  List<Note> _notes = [];
  List<Note> get notes => _notes;

  bool _isListView = false;
  bool get isListView => _isListView;

  void toggleViewMode() {
    _isListView = !_isListView;
    notifyListeners();
  }

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  /// Client-side filter by title (assignment Option B).
  List<Note> get filteredNotes {
    final q = _searchQuery.trim().toLowerCase();
    if (q.isEmpty) return _notes;
    return _notes.where((n) => n.title.toLowerCase().contains(q)).toList();
  }

  void setSearchQuery(String value) {
    _searchQuery = value;
    notifyListeners();
  }

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  void _attachNotesStream() {
    _notesSub?.cancel();
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    _notesSub = _firestore.getNotes().listen(
      (notes) {
        _notes = notes;
        _isLoading = false;
        _errorMessage = null;
        notifyListeners();
      },
      onError: (error) {
        _isLoading = false;
        _errorMessage = 'You are currently offline or an error occurred.';
        notifyListeners();
      },
    );
  }

  Future<void> addNote({required String title, required String content}) =>
      _firestore.addNote(title: title, content: content);

  Future<void> updateNote({
    required String id,
    required String title,
    required String content,
  }) =>
      _firestore.updateNote(id: id, title: title, content: content);

  Future<void> deleteNote(String id) => _firestore.deleteNote(id: id);

  @override
  void dispose() {
    _notesSub?.cancel();
    _authSub?.cancel();
    super.dispose();
  }
}
