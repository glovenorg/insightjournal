import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/journal_provider.dart';
import 'screens/journal_screen.dart';

void main() {
  runApp(const InsightJournalApp());
}

class InsightJournalApp extends StatelessWidget {
  const InsightJournalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => JournalProvider()),
      ],
      child: MaterialApp(
        title: 'Insight Journal',
        theme: ThemeData(primarySwatch: Colors.teal),
        home: const JournalScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
