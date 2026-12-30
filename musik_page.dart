import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'materi_model.dart'; // Mengimpor model data yang sudah kita buat

class MusikPage extends StatefulWidget {
  const MusikPage({Key? key}) : super(key: key);

  @override
  State<MusikPage> createState() => _MusikPageState();
}

class _MusikPageState extends State<MusikPage> {
  late Future<List<MateriModel>> _futureMusik;

  @override
  void initState() {
    super.initState();
    // Memanggil fungsi untuk mengambil data khusus kategori "Musik" saat halaman dibuka
    _futureMusik = fetchMusikData();
  }

  // Fungsi untuk mengambil data dari backend Python Flask
  Future<List<MateriModel>> fetchMusikData() async {
    // Alamat endpoint Flask di port 8080 dengan parameter kategori=Musik
    final url = Uri.parse('http://127.0.0.1:8080/api/materi?kategori=Musik');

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
            Icon(Icons.music_note, color: Color(0xFFFFFDE7)),
            SizedBox(width: 8),
            Text(
              'Arsip Musik Sikka',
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
        future: _futureMusik,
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

          final daftarMusik = snapshot.data ?? [];

          // 3. Jika data dari database masih kosong
          if (daftarMusik.isEmpty) {
            return const Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Text(
                  'Belum ada materi Musik yang di-upload dari dashboard.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black54, fontSize: 15),
                ),
              ),
            );
          }

          // 4. Menampilkan daftar materi musik dalam bentuk ListView
          return ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: daftarMusik.length,
            itemBuilder: (context, index) {
              final item = daftarMusik[index];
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