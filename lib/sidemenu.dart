import 'package:flutter/material.dart';
import 'package:tugas7pertemuan9_h1d023041/home_page.dart'; // Import HomePage
import 'package:tugas7pertemuan9_h1d023041/about_page.dart'; // Import AboutPage

class Sidemenu extends StatelessWidget {
  const Sidemenu({Key? key}): super (key: key);

  @override
  Widget build (BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            child: Text('Sidemenu'),
          ), // DrawerHeader
          
          // ListTile untuk Home Page [cite: 270]
          ListTile(
            leading: const Icon (Icons.home),
            title: const Text('Home'),
            onTap: () {
              // Navigasi ke halaman Home [cite: 274, 275]
              Navigator.push (
                context,
                MaterialPageRoute(
                  builder: (context) => const HomePage(),
                ), // MaterialPageRoute
              );
            },
          ), // ListTile
          
          // ListTile baru untuk About Page [cite: 333]
          ListTile(
            leading: const Icon (Icons.info),
            title: const Text('About'),
            onTap: () {
              // Navigasi ke halaman About
              Navigator.push (
                context,
                MaterialPageRoute(
                  builder: (context) => const AboutPage(),
                ), // MaterialPageRoute
              );
            },
          ), // ListTile
        ],
      ), // ListView
    ); // Drawer
  }
}