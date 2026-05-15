import 'package:flutter/material.dart';
import 'quotes_data.dart';

// Screen to add a new custom quote
class AddQuoteScreen extends StatefulWidget {
  @override
  _AddQuoteScreenState createState() => _AddQuoteScreenState();
}

class _AddQuoteScreenState extends State<AddQuoteScreen> {
  // Controllers for form fields
  final TextEditingController _textController = TextEditingController();
  final TextEditingController _authorController = TextEditingController();
  final _formKey = GlobalKey<FormState>();  // Form validation key

  // Save the quote and close the screen
  void _save() async {
    if (_formKey.currentState!.validate()) {
      String text = _textController.text.trim();
      String author = _authorController.text.trim();
      if (author.isEmpty) author = "Anonymous";
      await saveCustomQuote(Quote(text, author)); // Save to SharedPreferences

      Navigator.pop(context, true); // Return true to indicate success
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add New Quote'),
        backgroundColor: Colors.indigo,
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          // Gradient background from white to black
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
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Container(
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
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      " Add Your Quote ",
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                    SizedBox(height: 20),
                    // Quote text input
                    TextFormField(
                      controller: _textController,
                      style: TextStyle(color: Colors.black), // Black text for readability
                      decoration: InputDecoration(
                        labelText: 'Quote text',
                        labelStyle: TextStyle(color: Colors.black87),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20)),
                      ),
                      maxLines: 4,
                      validator: (v) =>
                          v == null || v.trim().isEmpty ? 'Required' : null,
                    ),
                    SizedBox(height: 16),
                    // Author input (optional)
                    TextFormField(
                      controller: _authorController,
                      style: TextStyle(color: Colors.black),
                      decoration: InputDecoration(
                        labelText: 'Author (optional)',
                        labelStyle: TextStyle(color: Colors.black87),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20)),
                      ),
                    ),
                    SizedBox(height: 32),
                    ElevatedButton.icon(
                      onPressed: _save,
                      icon: Icon(Icons.save),
                      label: Text('Save Quote'),
                      style: ElevatedButton.styleFrom(
                        padding:
                            EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                        backgroundColor: Colors.teal.shade700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}