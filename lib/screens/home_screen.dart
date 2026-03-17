import 'package:flashcard_quiz_app/widgets/flashcard_widgets.dart';
import 'package:flutter/material.dart';
import '../models/flashcard.dart';
import '../dialogs/add_edit_card_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {

  List<Flashcard> cards = [
    Flashcard(question: "Capital of Pakistan?", answer: "Islamabad"),
    Flashcard(question: "2 + 2 ?", answer: "4"),
  ];

  int currentIndex = 0;
  bool showAnswer = false;

  final questionController = TextEditingController();
  final answerController = TextEditingController();

  void addCard(Flashcard card) {
    setState(() {
      cards.add(card);
    });
  }

  void deleteCard() {
    setState(() {
      cards.removeAt(currentIndex);
      currentIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {

    if (cards.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text("Flashcards")),
        body: Center(child: Text("No Flashcards")),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Flashcard Quiz"),
        actions: [
          IconButton(
            icon: Icon(Icons.delete),
            onPressed: deleteCard,
          )
        ],
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          FlashcardWidget(
              card: cards[currentIndex],
              showAnswer: showAnswer
          ),

          ElevatedButton(
            onPressed: () {
              setState(() {
                showAnswer = !showAnswer;
              });
            },
            child: Text("Show Answer"),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (currentIndex > 0) {
                      currentIndex--;
                      showAnswer = false;
                    }
                  });
                },
                child: Text("Previous"),
              ),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (currentIndex < cards.length - 1) {
                      currentIndex++;
                      showAnswer = false;
                    }
                  });
                },
                child: Text("Next"),
              ),
            ],
          ),

          SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {

              questionController.clear();
              answerController.clear();

              showDialog(
                context: context,
                builder: (_) => AddEditCardDialog(
                  questionController: questionController,
                  answerController: answerController,
                  onSave: addCard,
                ),
              );
            },
            child: Text("Add Flashcard"),
          )
        ],
      ),
    );
  }
}