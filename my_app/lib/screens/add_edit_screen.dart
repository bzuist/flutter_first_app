import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/note.dart';

class AddEditScreen extends StatefulWidget {
  final Note? note;

  AddEditScreen({super.key, this.note});

  @override
  State<AddEditScreen> createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  final titleController = TextEditingController();
  final textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.note != null) {
      titleController.text = widget.note!.title;
      textController.text = widget.note!.text;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.note != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? "Редактировать" : "Новая заметка"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Заголовок"),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: textController,
              maxLines: 5,
              decoration: const InputDecoration(labelText: "Текст"),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.isEmpty ||
                    textController.text.isEmpty) return;

                if (isEditing) {
                  widget.note!.title = titleController.text;
                  widget.note!.text = textController.text;
                  Navigator.pop(context, widget.note);
                } else {
                  final note = Note(
                    id: const Uuid().v4(),
                    title: titleController.text,
                    text: textController.text,
                  );
                  Navigator.pop(context, note);
                }
              },
              child: Text(isEditing ? "Сохранить" : "Добавить"),
            ),
          ],
        ),
      ),
    );
  }
}
