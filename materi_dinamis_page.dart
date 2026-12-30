import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'materi_model.dart';

// Kelas Layanan API khusus untuk halaman ini
class ApiService {
  static Future<List<MateriModel>> fetchMateriByKategori(String kategori) async {
    // Menggunakan Uri.encodeComponent agar spasi pada kategori (misal: "Profil Sikka") 
    // aman dibaca oleh server URL tanpa error
    final encodedKategori = Uri.encodeComponent(kategori);
    final url = Uri.parse('http://127.0.0.1:8080/api/materi?kategori=$encodedKategori');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        List<dynamic> body = jsonDecode(response.body);
        return body.map((dynamic item) => MateriModel.fromJson(item)).toList();
      } else {
        throw Exception('Gagal memuat data dari server (Kode: ${response.statusCode})');
      }
    } catch (e) {
      throw Exception('Kesalahan koneksi: $e');
    }
  }
}

// Halaman Tampilan Materi Dinamis
class MateriDinamisPage extends StatefulWidget {
  final String title; // Menerima nama kategori (Contoh: "Tarian", "Profil Sikka", dll)

  const MateriDinamisPage({Key? key, required this.title}) : super(key: key);

  @override
  State<MateriDinamisPage> createState() => _MateriDinamisPageState();
}

class _MateriDinamisPageState extends State<MateriDinamisPage> {
  late Future<List<MateriModel>> _futureMateri;

  @override
  void initState() {
    super.initState();
    // Memanggil data dari server berdasarkan judul kategori yang dikirim
    _futureMateri = ApiService.fetchMateriByKategori(widget.title);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F6F0),
      appBar: AppBar(
        title: Text(
          'Kategori: ${widget.title}',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFFFFFDE7),
            fontSize: 18,
          ),
        ),
        backgroundColor: const Color(0xFF4A2E1B),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 2,
      ),
      body: FutureBuilder<List<MateriModel>>(
        future: _futureMateri,
        builder: (context, snapshot) {
          // 1. Tampilan saat data sedang dimuat
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF4A2E1B),
              ),
            );
          }

          // 2. Tampilan jika terjadi kesalahan/error koneksi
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

          final daftarMateri = snapshot.data ?? [];

          // 3. Tampilan jika data masih kosong
          if (daftarMateri.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Text(
                  'Belum ada materi "${widget.title}" yang di-upload dari dashboard.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.black54, fontSize: 15),
                ),
              ),
            );
          }

          // 4. Tampilan daftar materi dalam bentuk ListView kartu
          return ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: daftarMateri.length,
            itemBuilder: (context, index) {
              final item = daftarMateri[index];
              return _buildCardMateri(item);
            },
          );
        },
      ),
    );
  }

  // Desain Kartu (Card) untuk Setiap Item Materi
  Widget _buildCardMateri(MateriModel item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Menampilkan Foto jika ada
            if (item.imageUrl != null && item.imageUrl!.isNotEmpty)
              Image.network(
                item.imageUrl!,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 120,
                    color: const Color(0xFFD7CCC8),
                    child: const Center(
                      child: Icon(Icons.broken_image, size: 40, color: Colors.grey),
                    ),
                  );
                },
              ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.judul,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4A2E1B),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item.deskripsi,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.black87,
                      height: 1.4,
                    ),
                  ),
                  // Tombol Dokumen PDF jika di-upload
                  if (item.pdfUrl != null && item.pdfUrl!.isNotEmpty) ...[
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          // Aksi saat tombol PDF ditekan
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Membuka PDF: ${item.pdfUrl}'),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFD84315),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        icon: const Icon(Icons.picture_as_pdf, color: Colors.white),
                        label: const Text(
                          'Lihat Dokumen PDF',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}