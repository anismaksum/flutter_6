import 'package:flutter/material.dart';
import 'halaman_hasil_nama.dart';

class HalamanInputNama extends StatefulWidget {
  const HalamanInputNama({super.key});

  @override
  State<HalamanInputNama> createState() => _HalamanInputNamaState();
}

class _HalamanInputNamaState extends State<HalamanInputNama> {
  // 1. Deklarasikan kedua controller
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _alamatController = TextEditingController();

  @override
  void dispose() {
    // 2. Penting: Hapus kedua controller dari memori saat tidak digunakan
    _namaController.dispose();
    _alamatController.dispose();
    super.dispose();
  }

  void _kirimData() {
    final nama = _namaController.text.trim();
    final alamat = _alamatController.text.trim();

    // 3. Validasi: Cek apakah input kosong
    if (nama.isEmpty || alamat.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama dan Alamat harus diisi!')),
      );
      return;
    }

    // 4. Navigasi: Kirim kedua data ke halaman tujuan
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HalamanHasilNama(
          nama: nama,
          alamat: alamat, // Sekarang ini tidak akan error lagi
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Input Data Diri'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Input Nama
            TextField(
              controller: _namaController,
              decoration: const InputDecoration(
                labelText: 'Nama Lengkap',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // Input Alamat
            TextField(
              controller: _alamatController,
              decoration: const InputDecoration(
                labelText: 'Alamat',
                prefixIcon: Icon(Icons.location_on),
                border: OutlineInputBorder(),
              ),
              maxLines: 3, // Membuat kotak input lebih besar untuk alamat
            ),
            const SizedBox(height: 24),

            // Tombol Kirim
            ElevatedButton(
              onPressed: _kirimData,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: const Text('Kirim Data'),
            ),
          ],
        ),
      ),
    );
  }
}
