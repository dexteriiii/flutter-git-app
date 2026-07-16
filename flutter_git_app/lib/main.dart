import 'package:flutter/material.dart';
import 'screens/first_screen.dart'; // Import dari folder screens
import 'screens/home_page.dart';    // Import dari folder screens

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); // Sintaks key yang lebih modern

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Navigation App',
      theme: ThemeData(
        useMaterial3: true, // Mengaktifkan desain Material 3 yang modern
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      // Menggunakan Named Routes untuk manajemen navigasi yang lebih baik
      initialRoute: '/',
      routes: {
        '/': (context) => const FirstScreen(),
        '/home': (context) => const HomePage(),
      },
    ); 
  } 
}