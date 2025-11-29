// lib/services/storage_service.dart

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _todoListKey = 'todoList';

  // Fungsi untuk menyimpan data String
  Future<void> saveTodoList(String todoJson) async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString(_todoListKey, todoJson);
      debugPrint("Data daftar tugas berhasil disimpan.");
    } catch (e) {
      debugPrint("Gagal menyimpan data: $e");
    }
  }

  // Fungsi untuk mengambil data String yang tersimpan
  Future<String?> loadTodoList() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      String? todoJson = prefs.getString(_todoListKey);

      if (todoJson != null) {
        debugPrint("Data daftar tugas berhasil dimuat.");
      } else {
        debugPrint("Tidak ada data daftar tugas yang tersimpan.");
      }
      return todoJson;
    } catch (e) {
      debugPrint("Gagal memuat data: $e");
      return null;
    }
  }
}