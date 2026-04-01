import 'package:flutter/material.dart';
import 'package:frontend/models/note.dart';
import 'package:frontend/providers/notes_provider.dart';
import 'package:provider/provider.dart';

class EditNote extends StatefulWidget {
  final Note note;
  const EditNote({super.key, required this.note});

  @override
  State<EditNote> createState() => _EditNoteState();
}

class _EditNoteState extends State<EditNote> {
  TextEditingController titleController = TextEditingController();
  TextEditingController noteController = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    titleController.dispose();
    noteController.dispose();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    titleController.text = widget.note.title!;
    noteController.text = widget.note.content!;
  }

  void updateNote() {
    if (titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Title cannot be empty !")));
      return;
    }
    // Whatever updated text we have, assign to the note we have in constructor so that we dont update the other fields
    widget.note.title = titleController.text;
    widget.note.content = noteController.text;
    Provider.of<NotesProvider>(context, listen: false).updateNote(widget.note);
    ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Note Updated Successfully !")));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
              onPressed: () {
                Provider.of<NotesProvider>(context, listen: false)
                    .deleteNote(widget.note);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content: Text("Note Deleted Successfully !")));
                Navigator.pop(context);
              },
              icon: const Icon(
                Icons.delete,
                color: Colors.red,
              )),
          IconButton(
              onPressed: () {
                updateNote();
              },
              icon: const Icon(
                Icons.check_circle,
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
