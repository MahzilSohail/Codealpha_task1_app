import 'package:flutter/material.dart';
import '../models/flashcard.dart';

class FlashcardWidget extends StatelessWidget {
  final Flashcard card;
  final bool showAnswer;

  FlashcardWidget({required this.card, required this.showAnswer});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: EdgeInsets.all(20),
      child: Container(
        height: 200,
        alignment: Alignment.center,
        padding: EdgeInsets.all(20),
        child: Text(
          showAnswer ? card.answer : card.question,
          style: TextStyle(fontSize: 22),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}