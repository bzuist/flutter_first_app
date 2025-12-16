import 'package:flutter/material.dart';
import '../models/note.dart';

class DetailScreen extends StatelessWidget {
  final Note note;

  const DetailScreen({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(note.title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(note.text, style: const TextStyle(fontSize: 18)),
      ),
    );
  }
}
