import 'package:flutter/material.dart';

class SitusPage extends StatelessWidget {
  const SitusPage({Key? key}) : super(key: key);

  // Data dummy daftar situs bersejarah di Kabupaten Sikka
  final List<Map<String, String>> daftarSitus = const [
    {
      'nama': 'Gereja Tua Sikka',
      'lokasi': 'Kecamatan Lela',
      'kategori': 'Cagar Budaya',
      'deskripsi':
          'Gereja bersejarah peninggalan era kolonial Portugis dan Portugis-Melayu dengan arsitektur kayu khas dan motif tenun ikat pada dinding interiornya.',
    },
    {
      'nama': 'Jong Dobo',
      'lokasi': 'Kecamatan Hewokloang',
      'kategori': 'Situs Bahari & Tradisi',
      'deskripsi': 'Situs perahu batu tua sakral yang dipercaya masyarakat setempat sebagai peninggalan leluhur pembawa peradaban awal di wilayah Sikka.',
    },
    {
      'nama': 'Bekas Istana Raja Sikka',
      'lokasi': 'Kecamatan Lela',
      'kategori': 'Situs Sejarah',
      'deskripsi': 'Pusat pemerintahan Kerajaan Sikka pada masa lampau yang menjadi saksi bisu dinamika politik dan budaya diplomasi raja-raja Sikka.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F6F0), // Latar krem etnik
      
      // BAR ATAS (APPBAR)
      appBar: AppBar(
        title: const Text(
          'Situs Budaya Sikka',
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
        itemCount: daftarSitus.length,
        itemBuilder: (context, index) {
          final situs = daftarSitus[index];
          return _buildSitusCard(context, situs);
        },
      ),
    );
  }

  // FUNGSI PEMBUAT KARTU ITEM SITUS
  Widget _buildSitusCard(BuildContext context, Map<String, String> situs) {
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
            
            // BANNER VISUAL SITUS
            Container(
              height: 140,
              width: double.infinity,
              color: const Color(0xFF8D6E63),
              child: Stack(
                children: [
                  const Center(
                    child: Icon(
                      Icons.account_balance_rounded,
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
                        situs['kategori']!,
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

            // INFORMASI TEKS SITUS
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    situs['nama']!,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4A2E1B),
                    ),
                  ),
                  const SizedBox(height: 4),
                  
                  // LOKASI KECAMATAN
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 14, color: Color(0xFFD84315)),
                      const SizedBox(width: 4),
                      Text(
                        situs['lokasi']!,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFFD84315),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  
                  // DESKRIPSI SINGKAT
                  Text(
                    situs['deskripsi']!,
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