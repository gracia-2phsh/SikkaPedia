import 'package:flutter/material.dart';

class KategoriDetailPage extends StatelessWidget {
  final String kategori;

  const KategoriDetailPage({Key? key, required this.kategori}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(kategori),
        backgroundColor: const Color(0xFF4A2E1B),
      ),
      body: Center(
        child: Text(
          'Daftar materi untuk kategori: $kategori',
          style: const TextStyle(fontSize: 18),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

class KategoriPage extends StatelessWidget {
  const KategoriPage({Key? key}) : super(key: key);

  // Daftar kategori arsip budaya Sikkapedia
  // Pastikan nilai 'nama' sama persis dengan yang ada di database Python Flask
  final List<Map<String, String>> daftarKategori = const [
    {'nama': 'Tarian', 'tampil': 'Tari', 'icon': '💃'},
    {'nama': 'Musik', 'tampil': 'Musik', 'icon': '🎵'},
    {'nama': 'Profil_Sikka', 'tampil': 'Profil Sikka', 'icon': '🏛️'},
    {'nama': 'Tokoh', 'tampil': 'Tokoh', 'icon': '👤'},
    {'nama': 'Kuliner', 'tampil': 'Kuliner', 'icon': '🍲'},
    {'nama': 'Situs', 'tampil': 'Situs', 'icon': '🗺️'},
    {'nama': 'Ritus', 'tampil': 'Ritus', 'icon': '🕯️'},
    {'nama': 'Kosakata', 'tampil': 'Kosakata', 'icon': '📖'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F6F0),
      appBar: AppBar(
        title: const Text(
          'Kategori Arsip Sikkapedia',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFFFFFDE7),
            fontSize: 18,
          ),
        ),
        backgroundColor: const Color(0xFF4A2E1B),
        elevation: 2,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // Menampilkan 2 kolom ke samping
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.2,
        ),
        itemCount: daftarKategori.length,
        itemBuilder: (context, index) {
          final kategoriItem = daftarKategori[index];
          final String namaBackend = kategoriItem['nama']!;
          final String namaTampil = kategoriItem['tampil']!;
          final String icon = kategoriItem['icon']!;

          return InkWell(
            onTap: () {
              // Ketika kotak kategori ditekan, pindah ke halaman detail materi
              // sambil mengirimkan nama kategori ke server Python
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => KategoriDetailPage(kategori: namaBackend),
                ),
              );
            },
            borderRadius: BorderRadius.circular(16),
            child: Container(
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
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    icon,
                    style: const TextStyle(fontSize: 36),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    namaTampil,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4A2E1B),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}