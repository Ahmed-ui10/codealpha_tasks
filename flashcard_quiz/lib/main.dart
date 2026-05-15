import 'package:flutter/material.dart';
import 'flashcards_data.dart';
import 'flashcards_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Required for async before runApp
  await loadFlashcards(); // Load flashcards from storage
  runApp(FlashcardApp());
}

class FlashcardApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flashcard Quiz',
      theme: ThemeData.dark().copyWith(
        primaryColor: Colors.deepOrange,
        scaffoldBackgroundColor: Color(0xFF1A1A2E),
      ),
      home: FlashcardsScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
