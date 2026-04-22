import 'package:flutter/material.dart';

class HalamanHasilNama extends StatelessWidget {
  final String nama;
  final String alamat; // Tambahkan variabel untuk menampung alamat

  // Tambahkan 'required this.alamat' ke dalam constructor
  const HalamanHasilNama({super.key, required this.nama, required this.alamat});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Halaman Hasil')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Halo, $nama',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8), // Jarak kecil antara nama dan alamat
            Text(
              'Alamat: $alamat',
              style: const TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 24), // Jarak sebelum tombol kembali
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Kembali'),
            ),
          ],
        ),
      ),
    );
  }
}
