import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'materi_model.dart'; // Mengimpor model data yang sudah kita buat sebelumnya

class ProfilSikkaPage extends StatefulWidget {
  const ProfilSikkaPage({Key? key}) : super(key: key);

  @override
  State<ProfilSikkaPage> createState() => _ProfilSikkaPageState();
}

class _ProfilSikkaPageState extends State<ProfilSikkaPage> {
  late Future<List<MateriModel>> _futureProfilSikka;

  @override
  void initState() {
    super.initState();
    // Memanggil fungsi untuk mengambil data khusus kategori "Profil_Sikka" saat halaman dibuka
    _futureProfilSikka = fetchProfilSikkaData();
  }

  // Fungsi untuk mengambil data dari backend Python Flask
  Future<List<MateriModel>> fetchProfilSikkaData() async {
    // Menggunakan Uri.encodeComponent untuk menangani spasi atau karakter khusus pada kategori
    final kategoriQuery = Uri.encodeComponent('Profil_Sikka');
    final url = Uri.parse('http://127.0.0.1:8080/api/materi?kategori=$kategoriQuery');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        List<dynamic> body = jsonDecode(response.body);
        return body.map((dynamic item) => MateriModel.fromJson(item)).toList();
      } else {
        throw Exception('Server merespons dengan kode: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Gagal terhubung ke server: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F6F0),
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.location_city, color: Color(0xFFFFFDE7)),
            SizedBox(width: 8),
            Text(
              'Profil Sikka',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFFFFFDE7),
                fontSize: 18,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF4A2E1B),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: FutureBuilder<List<MateriModel>>(
        future: _futureProfilSikka,
        builder: (context, snapshot) {
          // 1. Saat data sedang dimuat oleh server
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF4A2E1B),
              ),
            );
          }

          // 2. Jika terjadi error atau gagal terhubung
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Text(
                  'Gagal memuat data dari dashboard.\nDetail: ${snapshot.error}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.redAccent, fontSize: 14),
                ),
              ),
            );
          }

          final daftarProfil = snapshot.data ?? [];

          // 3. Jika data dari database masih kosong
          if (daftarProfil.isEmpty) {
            return const Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Text(
                  'Belum ada materi Profil Sikka yang di-upload dari dashboard.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black54, fontSize: 15),
                ),
              ),
            );
          }

          // 4. Menampilkan daftar materi Profil Sikka dalam bentuk ListView
          return ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: daftarProfil.length,
            itemBuilder: (context, index) {
              final item = daftarProfil[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 16.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Menampilkan gambar jika ada
                      if (item.imageUrl != null && item.imageUrl!.isNotEmpty) ...[
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            item.imageUrl!,
                            height: 160,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(Icons.broken_image, size: 50, color: Colors.grey),
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                      // Judul Materi
                      Text(
                        item.judul,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF4A2E1B),
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Deskripsi / Penjelasan
                      Text(
                        item.deskripsi,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}