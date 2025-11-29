// lib/models/todo_item.dart

import 'package:uuid/uuid.dart';

// Digunakan untuk menghasilkan ID unik
const Uuid uuid = Uuid();

class TodoItem {
  final String id;
  String title;
  bool isDone;

  TodoItem({
    required this.title,
    this.isDone = false,
    String? id, // ID bisa diisi saat memuat dari penyimpanan, atau dibuat baru
  }) : id = id ?? uuid.v4(); // Jika ID tidak ada, buat ID baru

  // Konversi dari objek TodoItem ke Map (untuk JSON encoding)
  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'isDone': isDone,
  };

  // Konversi dari Map (JSON decoding) ke objek TodoItem
  factory TodoItem.fromJson(Map<String, dynamic> json) => TodoItem(
    id: json['id'] as String,
    title: json['title'] as String,
    isDone: json['isDone'] as bool,
  );
}