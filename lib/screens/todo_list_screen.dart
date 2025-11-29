// lib/screens/todo_list_screen.dart

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:todo_list_app/models/todo_item.dart';
import 'package:todo_list_app/services/storage_service.dart';
import 'package:todo_list_app/widgets/todo_dialog.dart';

// Enum untuk opsi filter
enum FilterOption { all, completed, incomplete }

class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  List<TodoItem> _todoList = [];
  final StorageService _storageService = StorageService();
  FilterOption _currentFilter = FilterOption.all;

  @override
  void initState() {
    super.initState();
    _loadTodos();
  }

  // --- LOGIKA PENYIMPANAN ---
  Future<void> _loadTodos() async {
    final jsonString = await _storageService.loadTodoList();
    if (jsonString != null && jsonString.isNotEmpty) {
      try {
        final List<dynamic> jsonList = jsonDecode(jsonString);
        setState(() {
          _todoList = jsonList.map((json) => TodoItem.fromJson(json)).toList();
        });
      } catch (e) {
        debugPrint('Gagal mendekode JSON: $e');
      }
    }
  }

  Future<void> _saveTodos() async {
    final jsonList = _todoList.map((item) => item.toJson()).toList();
    final jsonString = jsonEncode(jsonList);
    await _storageService.saveTodoList(jsonString);
  }

  // --- LOGIKA CRUD ---

  // Tambah/Edit Tugas
  void _openAddEditDialog({TodoItem? itemToEdit}) async {
    final result = await showDialog<TodoItem>(
      context: context,
      builder: (context) => TodoDialog(todoToEdit: itemToEdit),
    );

    if (result != null) {
      setState(() {
        if (itemToEdit == null) {
          // Tambah
          _todoList.add(result);
        } else {
          // Edit (objek sudah terupdate di dialog, cukup refresh list)
          // Baris ini tidak wajib, tapi memastikan state diperbarui
          _todoList = List.from(_todoList);
        }
      });
      _saveTodos();
    }
  }

  // Tandai Selesai/Belum
  void _toggleDone(TodoItem item) {
    setState(() {
      item.isDone = !item.isDone;
    });
    _saveTodos();
  }

  // Hapus Tugas
  void _deleteTodo(String id) {
    setState(() {
      _todoList.removeWhere((item) => item.id == id);
    });
    _saveTodos();
  }

  // --- LOGIKA FILTER ---
  List<TodoItem> get _filteredTodos {
    switch (_currentFilter) {
      case FilterOption.completed:
        return _todoList.where((item) => item.isDone).toList();
      case FilterOption.incomplete:
        return _todoList.where((item) => !item.isDone).toList();
      case FilterOption.all:
      default:
        return _todoList;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Tugas'),
        actions: [
          // Widget Filter
          PopupMenuButton<FilterOption>(
            initialValue: _currentFilter,
            onSelected: (FilterOption result) {
              setState(() {
                _currentFilter = result;
              });
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<FilterOption>>[
              const PopupMenuItem<FilterOption>(
                value: FilterOption.all,
                child: Text('Semua'),
              ),
              const PopupMenuItem<FilterOption>(
                value: FilterOption.completed,
                child: Text('Selesai'),
              ),
              const PopupMenuItem<FilterOption>(
                value: FilterOption.incomplete,
                child: Text('Belum Selesai'),
              ),
            ],
            icon: const Icon(Icons.filter_list),
          ),
        ],
      ),
      body: _todoList.isEmpty
          ? const Center(
        child: Text('Tidak ada tugas. Tambahkan tugas baru!'),
      )
          : ListView.builder(
        itemCount: _filteredTodos.length,
        itemBuilder: (context, index) {
          final todo = _filteredTodos[index];
          return Dismissible(
            key: ValueKey(todo.id),
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20.0),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            direction: DismissDirection.endToStart,
            onDismissed: (direction) => _deleteTodo(todo.id),
            child: Card(
              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: ListTile(
                title: Text(
                  todo.title,
                  style: TextStyle(
                    decoration: todo.isDone ? TextDecoration.lineThrough : null,
                    color: todo.isDone ? Colors.grey : null,
                  ),
                ),
                leading: Checkbox(
                  value: todo.isDone,
                  onChanged: (bool? value) => _toggleDone(todo),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () => _openAddEditDialog(itemToEdit: todo),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _deleteTodo(todo.id),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openAddEditDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }
}