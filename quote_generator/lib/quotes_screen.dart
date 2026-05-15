import 'package:flutter/material.dart';
import 'quotes_data.dart';
import 'add_quote_screen.dart';

// Main screen displaying random quotes
class QuoteScreen extends StatefulWidget {
  @override
  _QuoteScreenState createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen> {
  late Quote currentQuote; // Current displayed quote

  @override
  void initState() {
    super.initState();
    _getRandomQuote(); // Load a random quote when screen opens
  }

  // Select a random quote from allQuotes list
  void _getRandomQuote() {
    if (allQuotes.isEmpty) return;
    final randomIndex =
        DateTime.now().millisecondsSinceEpoch % allQuotes.length;
    setState(() {
      currentQuote = allQuotes[randomIndex];
    });
  }

  // Refresh the screen (e.g., after adding a new quote)
  void _refresh() {
    _getRandomQuote();
    setState(() {});
  }

  // Show a snackbar when a quote is successfully added
  void _showSuccessMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('✅ Quote added successfully!'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        centerTitle: true,
        title: Text('📖 Mega Quotes Library',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.white,
              Colors.cyan,
              Colors.lightBlue,
              Colors.blueAccent,
              Colors.indigo,
              Colors.deepPurple,
              Colors.blueGrey,
              Colors.black
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Quote card
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.deepPurple.shade800, Colors.purple.shade900],
                ),
                borderRadius: BorderRadius.circular(32),
                boxShadow: [
                  BoxShadow(
                      blurRadius: 12,
                      offset: Offset(0, 6),
                      color: Colors.black26)
                ],
              ),
              child: Column(
                children: [
                  Text(
                    currentQuote.text,
                    style: TextStyle(
                        fontSize: 22, fontStyle: FontStyle.italic, height: 1.4),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 20),
                  Text(
                    "— ${currentQuote.author}",
                    style: TextStyle(fontSize: 16, color: Colors.white70),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            // Button to get a new random quote
            ElevatedButton.icon(
              onPressed: _getRandomQuote,
              icon: Icon(Icons.refresh),
              label: Text("New Quote"),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                backgroundColor: Colors.deepPurple.shade700,
              ),
            ),
            SizedBox(height: 15),
            // Button to open AddQuoteScreen
            ElevatedButton.icon(
              onPressed: () async {
                bool? added = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (ctx) => AddQuoteScreen()),
                );
                if (added == true) {
                  _refresh();
                  _showSuccessMessage();
                }
              },
              icon: Icon(Icons.add),
              label: Text("Add Quote"),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                backgroundColor: Colors.teal.shade700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
