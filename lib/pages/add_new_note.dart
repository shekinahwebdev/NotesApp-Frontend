import 'package:flutter/material.dart';
import 'package:frontend/models/note.dart';
import 'package:frontend/providers/notes_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

class AddNewNote extends StatefulWidget {
  const AddNewNote({super.key});

  @override
  State<AddNewNote> createState() => _AddNewNoteState();
}

class _AddNewNoteState extends State<AddNewNote> {
  TextEditingController titleController = TextEditingController();
  TextEditingController noteController = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    titleController.dispose();
    noteController.dispose();
  }

  void addNewNote() async {
    if (titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Title cannot be empty !")));
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString("userid");
    Note newNote = Note(
      id: const Uuid().v1(), // Create unique ids
      userid: userId,
      title: titleController.text,
      content: noteController.text,
      dateadded: DateTime.now(),
    );

    Provider.of<NotesProvider>(context, listen: false).addNote(newNote);
    ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Note Added Successfully !")));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
              onPressed: () {
                addNewNote();
              },
              icon: const Icon(
                Icons.note_add,
                color: Colors.green,
                size: 30,
              ))
        ],
      ),
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                  hintText: "Title", border: InputBorder.none),
              style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              autofocus: true,
            ),
            Expanded(
              child: TextField(
                controller: noteController,
                maxLines: null,
                style: const TextStyle(fontSize: 20),
                decoration: const InputDecoration(
                    hintText: "Note", border: InputBorder.none),
              ),
            ),
          ],
        ),
      )),
    );
  }
}
