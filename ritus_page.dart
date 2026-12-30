import 'package:flutter/material.dart';

class RitusPage extends StatelessWidget {
  const RitusPage({Key? key}) : super(key: key);

  // Data daftar ritus adat Sikka
  final List<Map<String, String>> daftarRitus = const [
    {
      'nama': 'Gren Maho',
      'kategori': 'Ritus Syukur & Kesuburan',
      'deskripsi':
          'Upacara adat tertinggi masyarakat Sikka sebagai bentuk rasa syukur atas panen, perlindungan alam, dan permohonan keberkahan kepada Du’a Nian Tana (Sang Pencipta).',
    },
    {
      'nama': 'Tung Nulu',
      'kategori': 'Ritus Inisiasi & Daur Hidup',
      'deskripsi': 'Ritual adat pemotongan rambut pertama bagi anak-anak di Sikka sebagai bentuk penyucian dan doa perlindungan keselamatan dari para leluhur.',
    },
    {
      'nama': 'Pati Karapau',
      'kategori': 'Ritus Perdamaian & Adat',
      'deskripsi': 'Upacara penyembelihan kerbau dalam prosesi pembayar denda adat atau rekonsiliasi antar suku untuk mengembalikan keseimbangan sosial.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F6F0), // Warna latar krem etnik
      
      // BAR ATAS (APPBAR)
      appBar: AppBar(
        title: const Text(
          'Ritus & Upacara Adat',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFFFFFDE7),
            fontSize: 18,
          ),
        ),
        backgroundColor: const Color(0xFF4A2E1B), // Cokelat kayu etnik
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 2,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: daftarRitus.length,
        itemBuilder: (context, index) {
          final ritus = daftarRitus[index];
          return _buildRitusCard(context, ritus);
        },
      ),
    );
  }

  // FUNGSI PEMBUAT KARTU ITEM RITUS
  Widget _buildRitusCard(BuildContext context, Map<String, String> ritus) {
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
            
            // BANNER VISUAL RITUS
            Container(
              height: 130,
              width: double.infinity,
              color: const Color(0xFF6E473B), // Cokelat hangat
              child: Stack(
                children: [
                  const Center(
                    child: Icon(
                      Icons.family_restroom_rounded,
                      size: 60,
                      color: Colors.white60,
                    ),
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFD54F), // Kuning etnik
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        ritus['kategori']!,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF4A2E1B),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),

            // INFORMASI TEKS RITUS
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ritus['nama']!,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4A2E1B),
                    ),
                  ),
                  const SizedBox(height: 8),
                  
                  // DESKRIPSI SINGKAT MAKNA RITUS
                  Text(
                    ritus['deskripsi']!,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.black87,
                      height: 1.4,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}