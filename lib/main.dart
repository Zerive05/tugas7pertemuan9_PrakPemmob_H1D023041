import 'package:flutter/material.dart';
import 'package:tugas7pertemuan9_h1d023041/login_page.dart'; // Import LoginPage

void main() {
  runApp (const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build (BuildContext context) {
    return const MaterialApp(
      title: 'Flutter Menu',
      home: LoginPage(), // Halaman awal diarahkan ke LoginPage
    ); // MaterialApp
  }
}