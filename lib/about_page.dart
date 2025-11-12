import 'package:flutter/material.dart';
import 'package:tugas7pertemuan9_h1d023041/sidemenu.dart'; // Import Sidemenu

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build (BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Page'),
      ), // AppBar
      body: const Center(
        child: Text('Ini adalah halaman About'),
      ), // Center
      drawer: const Sidemenu(), // Sertakan Side Menu juga di halaman ini
    ); // Scaffold
  }
}