import 'package:flutter/material.dart';
import 'flashcards_data.dart';
import 'add_edit_flashcard.dart';

// Main screen that displays flashcards and handles navigation
class FlashcardsScreen extends StatefulWidget {
  @override
  _FlashcardsScreenState createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen> {
  // Force UI refresh after adding/editing
  void refreshUI() => setState(() {});

  @override
  Widget build(BuildContext context) {
    if (flashcards.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text('Flashcards')),
        body: Center(child: CircularProgressIndicator()),
      );
    }
    Flashcard current = flashcards[currentIndex];
    return Scaffold(
      appBar: AppBar(
        title: Text('📖 Flashcard Quiz'),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Tap to flip card
            GestureDetector(
              onTap: () => setState(() => showAnswer = !showAnswer),
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 20),
                padding: EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.deepOrange.shade800, Colors.red.shade900],
                  ),
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 12,
                      offset: Offset(0, 6),
                      color: Colors.black26,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      showAnswer ? current.answer : current.question,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                        height: 1.4,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 12),
                    Text(
                      showAnswer
                          ? "👆 Tap to see question"
                          : "👆 Tap to see answer",
                      style: TextStyle(fontSize: 14, color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              "Card ${currentIndex + 1} of ${flashcards.length}",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            // Navigation buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      currentIndex =
                          (currentIndex - 1 + flashcards.length) %
                          flashcards.length;
                      showAnswer = false;
                    });
                  },
                  icon: Icon(Icons.arrow_back, size: 32),
                ),
                IconButton(
                  onPressed: () {
                    setState(() => showAnswer = true);
                  },
                  icon: Icon(Icons.visibility, size: 32),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      currentIndex = (currentIndex + 1) % flashcards.length;
                      showAnswer = false;
                    });
                  },
                  icon: Icon(Icons.arrow_forward, size: 32),
                ),
              ],
            ),
            SizedBox(height: 20),
            // CRUD buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () async {
                    if (await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (ctx) => AddEditFlashcard()),
                    ))
                      refreshUI();
                  },
                  icon: Icon(Icons.add),
                  label: Text("Add"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () async {
                    if (await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (ctx) =>
                            AddEditFlashcard(editIndex: currentIndex),
                      ),
                    ))
                      refreshUI();
                  },
                  icon: Icon(Icons.edit),
                  label: Text("Edit"),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                ),
                ElevatedButton.icon(
                  onPressed: () async {
                    if (flashcards.length <= 1) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Cannot delete last card")),
                      );
                      return;
                    }
                    setState(() {
                      flashcards.removeAt(currentIndex);
                      if (currentIndex >= flashcards.length)
                        currentIndex = flashcards.length - 1;
                      showAnswer = false;
                    });
                    await saveFlashcards();
                  },
                  icon: Icon(Icons.delete),
                  label: Text("Delete"),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
