import 'package:flutter/material.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('First Screen'),
        // Warna diambil otomatis dari ColorScheme di main.dart
        backgroundColor: Theme.of(context).colorScheme.inversePrimary, 
      ),
      body: Center(
        // Menggunakan ElevatedButton.icon agar UI lebih menarik
        child: ElevatedButton.icon(
          icon: const Icon(Icons.arrow_forward),
          label: const Text('Go to Second Screen'),
          onPressed: () {
            // Navigasi kini jauh lebih singkat dan bersih!
            Navigator.pushNamed(context, '/home');
          },
        ), 
      ), 
    ); 
  } 
}