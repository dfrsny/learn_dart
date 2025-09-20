// format yang disupport adalah jpeg, png, gif, bmp, webp
// ukuran file maksimal 10MB
// jenis provider image yaitu assets, network, file, memory

import 'package:flutter/material.dart';

class ImageWidget extends StatelessWidget {
  const ImageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Image Widget Example')),
      // Menggunakan SingleChildScrollView untuk memungkinkan gulir
      // dan menghindari kesalahan "unbounded height".
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Gambar dari aset (pastikan file 'sky.png' ada di path yang benar)
              Image.asset('assets/images/sky.png'),
              const SizedBox(height: 20),
              // Gambar dari network
              Image.asset('assets/images/akhir.png'),
              const SizedBox(height: 20),
              // Contoh lain dari gambar network
              Image.asset('assets/images/satu.png'),
              const SizedBox(height: 20),
              Image.asset('assets/images/tiga.png'),
              const SizedBox(height: 20),
              // Contoh gambar network lainnya
              const SizedBox(height: 20),
              const Text('Scroll ke bawah untuk melihat semua gambar.'),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
