import 'package:flutter/material.dart';
import '../models/entry.dart';

class JournalProvider with ChangeNotifier {
  final List<JournalEntry> _entries = [];

  List<JournalEntry> get entries => _entries;

  void addEntry(String text, String mood) {
    _entries.insert(0, JournalEntry(
      id: DateTime.now().toString(),
      text: text,
      mood: mood,
      date: DateTime.now(),
    ));
    notifyListeners();
  }
}
