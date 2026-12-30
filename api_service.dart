import 'dart:convert';
import 'package:http/http.dart' as http;
import 'materi_model.dart';

class ApiService {
  // Fungsi untuk mengambil data dari server Flask berdasarkan kategori
  static Future<List<MateriModel>> fetchMateriByKategori(String kategori) async {
    // URL Backend Python Flask yang aktif di port 8080
    final url = Uri.parse('http://127.0.0.1:8080/api/materi?kategori=$kategori');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        List<dynamic> body = jsonDecode(response.body);
        return body.map((dynamic item) => MateriModel.fromJson(item)).toList();
      } else {
        throw Exception('Gagal memuat data dari server (Kode: ${response.statusCode})');
      }
    } catch (e) {
      throw Exception('Kesalahan koneksi ke server: $e');
    }
  }
}