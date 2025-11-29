/// Entry point aplikasi Todo List
/// File: lib/main.dart

import 'package:flutter/material.dart';
import 'screens/todo_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Judul aplikasi
      title: 'Aplikasi Daftar Tugas',

      // Hilangkan banner debug
      debugShowCheckedModeBanner: false,

      // Theme aplikasi
      theme: ThemeData(
        // Color scheme
        primarySwatch: Colors.blue,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),

        // Visual density
        visualDensity: VisualDensity.adaptivePlatformDensity,

        // AppBar theme
        appBarTheme: const AppBarTheme(
          elevation: 2,
          centerTitle: true,
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),

        // Card theme
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),

        // FloatingActionButton theme
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
      ),

      themeMode: ThemeMode.light,

      // Home screen
      home: const TodoListScreen(),
    );
  }
}