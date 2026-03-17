import 'package:flutter/material.dart';
import '../models/flashcard.dart';

class AddEditCardDialog extends StatelessWidget {
  final TextEditingController questionController;
  final TextEditingController answerController;
  final Function(Flashcard) onSave;

  AddEditCardDialog({
    required this.questionController,
    required this.answerController,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Add Flashcard"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: questionController,
            decoration: InputDecoration(labelText: "Question"),
          ),
          TextField(
            controller: answerController,
            decoration: InputDecoration(labelText: "Answer"),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            onSave(Flashcard(
              question: questionController.text,
              answer: answerController.text,
            ));
            Navigator.pop(context);
          },
          child: Text("Save"),
        )
      ],
    );
  }
}