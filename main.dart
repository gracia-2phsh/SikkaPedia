import 'package:flutter/material.dart';
import 'home_page.dart'; // Menghubungkan ke file home_page yang baru kita buat

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Menghilangkan pita merah tulisan debug di pojok layar
      title: 'Sikkapedia',
      home: HomePage(), // Meminta aplikasi langsung memunculkan halaman utama saat dibuka
    );
  }
}