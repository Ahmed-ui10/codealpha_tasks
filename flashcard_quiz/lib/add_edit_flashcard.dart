import 'package:flutter/material.dart';
import 'flashcards_data.dart';

// Screen for adding or editing a single flashcard
class AddEditFlashcard extends StatefulWidget {
  final int? editIndex; // If not null, we are editing an existing card
  const AddEditFlashcard({this.editIndex});
  @override
  _AddEditFlashcardState createState() => _AddEditFlashcardState();
}

class _AddEditFlashcardState extends State<AddEditFlashcard> {
  final _formKey = GlobalKey<FormState>(); // Form validation key
  final TextEditingController _qCtrl = TextEditingController();
  final TextEditingController _aCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    // If editing, pre-fill the form with existing data
    if (widget.editIndex != null) {
      _qCtrl.text = flashcards[widget.editIndex!].question;
      _aCtrl.text = flashcards[widget.editIndex!].answer;
    }
  }

  // Save the flashcard (add or edit) and close the screen
  void _save() async {
    if (_formKey.currentState!.validate()) {
      String newQ = _qCtrl.text.trim();
      String newA = _aCtrl.text.trim();
      if (widget.editIndex != null) {
        // Update existing card
        flashcards[widget.editIndex!] = Flashcard(question: newQ, answer: newA);
      } else {
        // Add new card
        flashcards.add(Flashcard(question: newQ, answer: newA));
      }
      await saveFlashcards(); // Persist to SharedPreferences
      Navigator.pop(context, true); // Return true to indicate success
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.editIndex == null ? "Add Flashcard" : "Edit Flashcard",
        ),
        backgroundColor: Colors.deepOrange,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          // Gradient background from white to red/orange
          gradient: LinearGradient(
            colors: [
              Colors.white,
              Colors.orange,
              Colors.deepOrange,
              Colors.redAccent,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                borderRadius: BorderRadius.circular(32),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 12,
                    offset: Offset(0, 6),
                    color: Colors.black26,
                  ),
                ],
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.editIndex == null
                          ? "➕ New Flashcard"
                          : "✏️ Edit Flashcard",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepOrange,
                      ),
                    ),
                    SizedBox(height: 20),
                    // Question input field
                    TextFormField(
                      controller: _qCtrl,
                      style: TextStyle(
                        color: Colors.black,
                      ), // Black text on white background
                      decoration: InputDecoration(
                        labelText: "Question",
                        labelStyle: TextStyle(color: Colors.black87),
                        border: OutlineInputBorder(),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                      validator: (v) => v!.trim().isEmpty ? "Required" : null,
                    ),
                    SizedBox(height: 16),
                    // Answer input field
                    TextFormField(
                      controller: _aCtrl,
                      style: TextStyle(color: Colors.black),
                      decoration: InputDecoration(
                        labelText: "Answer",
                        labelStyle: TextStyle(color: Colors.black87),
                        border: OutlineInputBorder(),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                      validator: (v) => v!.trim().isEmpty ? "Required" : null,
                    ),
                    SizedBox(height: 32),
                    ElevatedButton.icon(
                      onPressed: _save,
                      icon: Icon(Icons.save),
                      label: Text("Save"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange,
                        padding: EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 12,
                        ),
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
