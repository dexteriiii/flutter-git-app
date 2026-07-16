import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Second Screen'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: ElevatedButton.icon(
          icon: const Icon(Icons.arrow_back),
          label: const Text('Go back to First Screen'),
          onPressed: () {
            // Logika pop tetap sama, untuk kembali ke halaman sebelumnya
            Navigator.pop(context);
          },
        ), 
      ), 
    ); 
  } 
}