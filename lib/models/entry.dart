class JournalEntry {
  final String id;
  final String text;
  final String mood; // 'Happy', 'Neutral', 'Sad'
  final DateTime date;

  JournalEntry({required this.id, required this.text, required this.mood, required this.date});
}
