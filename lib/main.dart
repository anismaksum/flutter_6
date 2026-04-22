import 'package:flutter/material.dart';
import 'package:flutter_6/halaman_input_nama.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Navigasi Dasar',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      // HAPUS 'const' di bawah ini
      home: HalamanInputNama(),
    );
  }
}
