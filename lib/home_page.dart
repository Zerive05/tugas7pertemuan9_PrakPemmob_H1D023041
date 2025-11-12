import 'package:flutter/material.dart';
import 'package:tugas7pertemuan9_h1d023041/sidemenu.dart'; // Import Sidemenu
import 'package:shared_preferences/shared_preferences.dart'; // Import shared preferences

class HomePage extends StatefulWidget {
  const HomePage({Key? key}): super (key: key);
  
  @override
  // ignore: library_private_types_in_public_api
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // ignore: prefer_typing_uninitialized_variables
  var namauser;

  // Fungsi untuk memuat username dari local storage [cite: 229, 230]
  void _loadUsername() async {
    // Inisalisasi share preferences [cite: 192, 193]
    SharedPreferences prefs = await SharedPreferences.getInstance();
    
    // Ambil Username yang sudah tersimpan [cite: 194, 195]
    setState(() {
      namauser = prefs.getString('username');
    });
    // Set username on UI (dilakukan di setState) [cite: 196, 197]
  }

  @override
  Widget build (BuildContext context) {
    _loadUsername(); // Panggil fungsi saat build
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
      ), // AppBar
      body: Center(
        // Tampilkan username yang sudah dimuat [cite: 221]
        child: Text('Ini adalah halaman User $namauser'),
      ), // Center
      drawer: const Sidemenu(), // Menambahkan Side Menu [cite: 232, 223]
    ); // Scaffold
  }
}