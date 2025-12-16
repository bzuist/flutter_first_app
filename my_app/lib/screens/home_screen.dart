import 'package:flutter/material.dart';
import '../models/note.dart';
import '../services/notes_service.dart';
import 'add_edit_screen.dart';
import 'detail_screen.dart';
import 'about_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final NotesService _service = NotesService();
  List<Note> notes = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    notes = await _service.loadNotes();
    setState(() {});
  }

  Future<void> _save() async {
    await _service.saveNotes(notes);
  }

  void _addNote() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AddEditScreen(),
      ),
    );

    if (result is Note) {
      setState(() => notes.add(result));
      _save();
    }
  }

  void _openDetail(Note note) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailScreen(note: note),
      ),
    );
  }

  void _openAbout() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AboutScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Заметки'),
        actions: [
          IconButton(
            onPressed: _openAbout,
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      body: notes.isEmpty
          ? const Center(child: Text("Нет заметок"))
          : ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];
                return ListTile(
                  title: Text(note.title),
                  subtitle: Text(
                    note.text,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: () => _openDetail(note),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNote,
        child: const Icon(Icons.add),
      ),
    );
  }
}
