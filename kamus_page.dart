import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class KamusPage extends StatefulWidget {
  const KamusPage({Key? key}) : super(key: key);

  @override
  State<KamusPage> createState() => _KamusPageState();
}

class _KamusPageState extends State<KamusPage> {
  List<dynamic> _kamusList = [];
  bool _isLoading = true;
  String _errorMessage = '';
  
  // Controller untuk pencarian di halaman Terjemahan
  final TextEditingController _searchController = TextEditingController();
  List<dynamic> _hasilPencarian = [];

  // Status arah terjemahan: true = Sikka ke Indonesia, false = Indonesia ke Sikka
  bool _isSikkaKeIndo = true;

  // URL Web App Google Apps Script kamu
  final String _apiUrl =
      'https://script.google.com/macros/s/AKfycbyAayABRYb4smUYyxQMg2BaFWC8-b7ozYX_xw5vFkC9-1L-xGx593SwhfpB_-nuBUjhvg/exec';

  @override
  void initState() {
    super.initState();
    _fetchKamusData();
    _searchController.addListener(_lakukanPencarian);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Fungsi mengambil data dari Google Sheets
  Future<void> _fetchKamusData() async {
    try {
      final response = await http.get(Uri.parse(_apiUrl));

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        setState(() {
          _kamusList = data;
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage = 'Gagal memuat data (Kode: ${response.statusCode})';
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Gagal terhubung ke Google Sheets: $e';
      });
    }
  }

  // Fungsi pencarian ala Google Translate yang disempurnakan
  void _lakukanPencarian() {
    final query = _searchController.text.toLowerCase().trim();
    if (query.isEmpty) {
      setState(() {
        _hasilPencarian = [];
      });
      return;
    }

    setState(() {
      _hasilPencarian = _kamusList.where((item) {
        final keys = item.keys.toList();
        
        // Mengambil teks Bahasa Sikka (Kolom A - Index 0)
        final bahasaSikka = keys.isNotEmpty ? item[keys[0]]?.toString().toLowerCase().trim() ?? '' : '';
        
        // Mengambil teks Bahasa Indonesia (Kolom H - Index 7)
        final artiIndo = keys.length > 7 ? item[keys[7]]?.toString().toLowerCase().trim() ?? '' : '';

        if (_isSikkaKeIndo) {
          // Mode Sikka ke Indonesia: cari berdasarkan kata Sikka
          return bahasaSikka.contains(query);
        } else {
          // Mode Indonesia ke Sikka: cari berdasarkan arti Indonesia
          return artiIndo.contains(query);
        }
      }).toList();
    });
  }

  // Fungsi menukar arah bahasa
  void _tukarBahasa() {
    setState(() {
      _isSikkaKeIndo = !_isSikkaKeIndo;
      _searchController.clear();
      _hasilPencarian = [];
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF9F6F0), // Krem Sikka
        appBar: AppBar(
          title: const Text('Sikkapedia - Kamus Digital'),
          backgroundColor: const Color(0xFF4A2E1B), // Cokelat tua khas
          foregroundColor: const Color(0xFFFFFDE7),
          bottom: const TabBar(
            indicatorColor: Color(0xFFFFD54F),
            labelColor: Color(0xFFFFD54F),
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(icon: Icon(Icons.translate), text: 'Terjemahan'),
              Tab(icon: Icon(Icons.menu_book), text: 'Beranda Kamus'),
            ],
          ),
        ),
        body: _isLoading
            ? const Center(child: CircularProgressIndicator(color: Color(0xFF4A2E1B)))
            : _errorMessage.isNotEmpty
                ? Center(child: Text(_errorMessage, style: const TextStyle(color: Colors.red)))
                : TabBarView(
                    children: [
                      // HALAMAN 1: TERJEMAHAN (Ala Google Translate)
                      _buildHalamanTerjemahan(),
                      
                      // HALAMAN 2: BERANDA KAMUS (Semua Kata)
                      _buildHalamanBerandaKamus(),
                    ],
                  ),
      ),
    );
  }

  // Widget Halaman Terjemahan
  Widget _buildHalamanTerjemahan() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // Kotak Pilihan Bahasa & Tombol Tukar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 2,
                  blurRadius: 5,
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  _isSikkaKeIndo ? 'Bahasa Sikka' : 'Bahasa Indonesia',
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4A2E1B)),
                ),
                IconButton(
                  icon: const Icon(Icons.swap_horiz, color: Color(0xFF4A2E1B)),
                  onPressed: _tukarBahasa,
                ),
                Text(
                  _isSikkaKeIndo ? 'Bahasa Indonesia' : 'Bahasa Sikka',
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4A2E1B)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Kolom Masukkan Kata Pencarian
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: _isSikkaKeIndo ? 'Ketik kata Sikka...' : 'Ketik kata Indonesia...',
              prefixIcon: const Icon(Icons.search, color: Color(0xFF4A2E1B)),
              suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                      },
                    )
                  : null,
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Hasil Pencarian / Terjemahan
          if (_searchController.text.isNotEmpty) ...[
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Hasil Terjemahan:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF4A2E1B)),
              ),
            ),
            const SizedBox(height: 8),
            _hasilPencarian.isEmpty
                ? const Card(
                    child: Padding(
                      padding: EdgeInsets.all(20.0),
                      child: Center(child: Text('Kata tidak ditemukan dalam kamus.')),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _hasilPencarian.length,
                    itemBuilder: (context, index) {
                      final item = _hasilPencarian[index];
                      final keys = item.keys.toList();
                      final kataSikka = keys.isNotEmpty ? item[keys[0]]?.toString() ?? '' : '';
                      final contohKalimat = keys.length > 2 ? item[keys[2]]?.toString() ?? '' : '';
                      final artiIndo = keys.length > 7 ? item[keys[7]]?.toString() ?? '' : '';

                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _isSikkaKeIndo ? kataSikka : artiIndo,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF4A2E1B),
                                ),
                              ),
                              const Divider(height: 20),
                              Text(
                                'Terjemahan: ${_isSikkaKeIndo ? artiIndo : kataSikka}',
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87),
                              ),
                              if (contohKalimat.isNotEmpty) ...[
                                const SizedBox(height: 8),
                                Text(
                                  'Contoh Kalimat: "$contohKalimat"',
                                  style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic, color: Colors.grey),
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ] else ...[
            const Center(
              child: Padding(
                padding: EdgeInsets.only(top: 40.0),
                child: Text(
                  'Masukkan kata yang ingin diterjemahkan.',
                  style: TextStyle(color: Colors.grey, fontSize: 15),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  // Widget Halaman Beranda Kamus (Menampilkan Semua Kata)
  Widget _buildHalamanBerandaKamus() {
    return ListView.builder(
      padding: const EdgeInsets.all(12.0),
      itemCount: _kamusList.length,
      itemBuilder: (context, index) {
        final item = _kamusList[index];
        final keys = item.keys.toList();
        final kataSikka = keys.isNotEmpty ? item[keys[0]]?.toString() ?? '' : '';
        final artiIndo = keys.length > 7 ? item[keys[7]]?.toString() ?? '' : '';
        final contohKalimat = keys.length > 2 ? item[keys[2]]?.toString() ?? '' : '';

        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          child: ListTile(
            title: Text(
              kataSikka,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Color(0xFF4A2E1B),
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(artiIndo, style: const TextStyle(fontSize: 14, color: Colors.black87)),
                if (contohKalimat.isNotEmpty)
                  Text('Contoh: "$contohKalimat"', style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: Colors.grey)),
              ],
            ),
          ),
        );
      },
    );
  }
}