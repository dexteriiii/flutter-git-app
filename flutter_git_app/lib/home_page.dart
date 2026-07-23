import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final String nama;

  const HomePage({super.key, required this.nama});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF3E0),
      appBar: AppBar(
        title: const Text('Second Screen'),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        // TAMBAHAN: Gunakan Center agar keseluruhan Column diposisikan di tengah layar
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // Posisi elemen di tengah vertikal
            crossAxisAlignment: CrossAxisAlignment.center, // Posisi elemen di tengah horizontal
            children: [
              const Icon(
                Icons.check_circle_outline,
                size: 100,
                color: Colors.deepOrange,
              ),
              const SizedBox(height: 24),
              
              Text(
                'Halo, $nama! 🎉',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrange,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 16),
              const Text(
                'Data berhasil dikirim dan Anda sekarang berada di Halaman Kedua.',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              
              // UBAH: Spacer() dihapus agar tombol tidak terdorong ke bawah
              // Diganti dengan SizedBox untuk memberi jarak ruang antara teks dan tombol
              const SizedBox(height: 40),
              
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 6,
                ),
                onPressed: () {
                  // Kembali ke Halaman Pertama
                  Navigator.pop(context);
                },
                child: const Text(
                  'Go back to First Screen',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}