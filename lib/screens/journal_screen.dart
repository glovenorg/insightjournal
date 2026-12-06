import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/journal_provider.dart';
import 'package:intl/intl.dart';

class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  final _textController = TextEditingController();
  String _selectedMood = '😊';

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<JournalProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Insight Journal')),
      body: Column(
        children: [
          // Input Area
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: ['😊', '😐', '😔', '🤔'].map((mood) {
                    return GestureDetector(
                      onTap: () => setState(() => _selectedMood = mood),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: _selectedMood == mood ? Colors.blue[100] : Colors.transparent,
                          shape: BoxShape.circle,
                        ),
                        child: Text(mood, style: const TextStyle(fontSize: 30)),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _textController,
                  decoration: const InputDecoration(
                    hintText: "What's on your mind?",
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_textController.text.isNotEmpty) {
                        provider.addEntry(_textController.text, _selectedMood);
                        _textController.clear();
                        FocusScope.of(context).unfocus();
                      }
                    },
                    child: const Text('Save Entry'),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          // List Area
          Expanded(
            child: ListView.builder(
              itemCount: provider.entries.length,
              itemBuilder: (context, index) {
                final entry = provider.entries[index];
                return ListTile(
                  leading: Text(entry.mood, style: const TextStyle(fontSize: 30)),
                  title: Text(entry.text, maxLines: 2, overflow: TextOverflow.ellipsis),
                  subtitle: Text(DateFormat.yMMMd().add_jm().format(entry.date)),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
