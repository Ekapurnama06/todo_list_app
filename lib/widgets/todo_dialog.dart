// lib/widgets/todo_dialog.dart

import 'package:flutter/material.dart';
import 'package:todo_list_app/models/todo_item.dart';

class TodoDialog extends StatefulWidget {
  final TodoItem? todoToEdit; // Jika ini untuk edit, isikan item yang akan diedit

  const TodoDialog({super.key, this.todoToEdit});

  @override
  State<TodoDialog> createState() => _TodoDialogState();
}

class _TodoDialogState extends State<TodoDialog> {
  final TextEditingController _controller = TextEditingController();
  bool get isEditing => widget.todoToEdit != null;

  @override
  void initState() {
    super.initState();
    if (isEditing) {
      _controller.text = widget.todoToEdit!.title;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(isEditing ? 'Edit Tugas' : 'Tambah Tugas Baru'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        decoration: const InputDecoration(
          hintText: 'Masukkan nama tugas...',
        ),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: () {
            final title = _controller.text.trim();
            if (title.isNotEmpty) {
              if (isEditing) {
                // Jika edit, update judul di objek yang ada
                widget.todoToEdit!.title = title;
                Navigator.pop(context, widget.todoToEdit);
              } else {
                // Jika tambah, buat objek baru
                final newTodo = TodoItem(title: title);
                Navigator.pop(context, newTodo);
              }
            }
          },
          child: Text(isEditing ? 'Simpan' : 'Tambah'),
        ),
      ],
    );
  }
}