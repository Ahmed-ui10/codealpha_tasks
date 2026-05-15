import 'package:flutter/material.dart';
import 'quotes_screen.dart';
import 'quotes_data.dart';

// App entry point
void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Required for async operations before runApp
  await loadCustomQuotes();   // Load quotes from local storage before building UI
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quotes App',
      theme: ThemeData.dark().copyWith(
        primaryColor: Colors.deepPurple,
        scaffoldBackgroundColor: Color(0xFF0A0E1A),
      ),
      home: QuoteScreen(),
      debugShowCheckedModeBanner: false, // Remove debug banner
    );
  }
}