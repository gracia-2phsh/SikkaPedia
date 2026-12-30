import 'dart:async';
import 'package:flutter/material.dart';
import 'detail_artikel_page.dart';
import 'materi_dinamis_page.dart';
import 'kamus_page.dart';
import 'situs_page.dart';
import 'ritus_page.dart';
import 'daftar_artikel_page.dart';



class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Controller & Timer Khusus Banner Artikel & Tradisi (Banner Bawah)
  final PageController _artikelPageController = PageController();
  int _currentArtikelPage = 0;
  Timer? _artikelTimer;

  // Data Daftar Artikel & Tradisi
  final List<Map<String, String>> _artikelList = [
    {
      'title': 'Mengenal Ragam Motif Tenun Ikat Sikka',
      'category': 'Tenun & Kriya',
      'subtitle': 'Tenun ikat Sikka bukan sekadar kain, melainkan simbol status adat dan rekam jejak sejarah leluhur...',
      'content': 'Tenun Ikat Sikka memiliki ragam motif etnik yang sarat akan nilai sejarah dan filosofi hidup masyarakat Sikka. Setiap helaian benang ditenun dengan ketelitian tinggi menggunakan pewarna alami...',
      'image': 'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?auto=format&fit=crop&w=800&q=80',
    },
    {
      'title': 'Tradisi Ritus Adat Gren Mahe',
      'subtitle': 'Upacara ucapan syukur dan permohonan perlindungan kepada Sang Pencipta dan para leluhur...',
      'category': 'Ritus Adat',
      'content': 'Gren Mahe merupakan salah satu ritus adat terbesar masyarakat Sikka yang dilaksanakan di mesbah batu sakral (Mahe). Ritus ini diselenggarkan untuk menjaga keseimbangan alam dan spiritual...',
      'image': 'https://images.unsplash.com/photo-1516483638261-f4dbaf036963?auto=format&fit=crop&w=800&q=80',
    },
    {
      'title': 'Kekayaan Tarian Tradisional Sikka',
      'category': 'Seni Pertunjukan',
      'subtitle': 'Keindahan gerak tari Hegong dan Tua Reta Lou yang sarat makna kebersamaan...',
      'content': 'Seni tari di Sikka melambangkan semangat kegembiraan dan kebersamaan. Tari Hegong kerap dipentaskan pada acara penyambutan tamu kehormatan serta perayaan adat penting...',
      'image': 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=800&q=80',
    },
  ];

  @override
  void initState() {
    super.initState();
    
    // Timer Otomatis Banner Artikel & Tradisi (Berganti tiap 3 Detik)
    _artikelTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (!mounted) return;
      if (_currentArtikelPage < _artikelList.length - 1) {
        _currentArtikelPage++;
      } else {
        _currentArtikelPage = 0;
      }
      if (_artikelPageController.hasClients) {
        _artikelPageController.animateToPage(
          _currentArtikelPage,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _artikelTimer?.cancel();
    _artikelPageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F6F0),
      appBar: AppBar(
        title: const Text(
          'SIKKAPEDIA',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 2.0,
            color: Color(0xFFFFFDE7),
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF4A2E1B),
        elevation: 2,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Banner Atas
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF4A2E1B), Color(0xFF6E473B)],
                ),
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
              ),
              padding: const EdgeInsets.only(left: 24, right: 24, top: 20, bottom: 35),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Mai Sai!',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFFFFD54F)),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Pustaka Budaya Digital Kabupaten Sikka',
                    style: TextStyle(fontSize: 15, color: Colors.white70, height: 1.4),
                  ),
                ],
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Jelajahi Budaya',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF4A2E1B)),
                  ),
                  const SizedBox(height: 12),
                  
                  // Menu Baris 1
                  Row(
                    children: [
                      _buildMenuButton(
                        context: context,
                        icon: Icons.translate_rounded,
                        title: 'Kamus Sikka',
                        subtitle: 'Kosakata & Audio',
                        iconColor: const Color(0xFFD84315),
                        bgColor: const Color(0xFFFFF8E1),
                        hoverColor: const Color(0xFFFFECB3),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => KamusPage()),
                          );
                        },
                      ),
                      const SizedBox(width: 8),
                      _buildMenuButton(
                        context: context,
                        icon: Icons.auto_stories_rounded,
                        title: 'Profil Sikka',
                        subtitle: 'Wilayah & Sejarah',
                        iconColor: const Color(0xFF4A2E1B),
                        bgColor: const Color(0xFFEFEBE9),
                        hoverColor: const Color(0xFFD7CCC8),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const MateriDinamisPage(title: 'Profil Sikka'),
                            ),
                          );
                        },
                      ),
                      const SizedBox(width: 8),
                      _buildMenuButton(
                        context: context,
                        icon: Icons.person_2_rounded,
                        title: 'Tokoh',
                        subtitle: 'Tokoh Budaya',
                        iconColor: const Color(0xFF4A2E1B),
                        bgColor: const Color(0xFFEFEBE9),
                        hoverColor: const Color(0xFFD7CCC8),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const MateriDinamisPage(title: 'Tokoh Budaya Sikka'),
                            ),
                          );
                        },
                      ),
                      const SizedBox(width: 8),
                      _buildMenuButton(
                        context: context,
                        icon: Icons.fastfood_rounded,
                        title: 'Kuliner',
                        subtitle: 'Kuliner Lokal',
                        iconColor: const Color(0xFF4A2E1B),
                        bgColor: const Color(0xFFEFEBE9),
                        hoverColor: const Color(0xFFD7CCC8),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const MateriDinamisPage(title: 'Kuliner Lokal Sikka'),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  
                  // Menu Baris 2
                  Row(
                    children: [
                      _buildMenuButton(
                        context: context,
                        icon: Icons.account_balance_rounded,
                        title: 'Situs',
                        subtitle: 'Situs Budaya',
                        iconColor: const Color(0xFF4A2E1B),
                        bgColor: const Color(0xFFEFEBE9),
                        hoverColor: const Color(0xFFD7CCC8),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => SitusPage()),
                          );
                        },
                      ),
                      const SizedBox(width: 8),
                      _buildMenuButton(
                        context: context,
                        icon: Icons.family_restroom_rounded,
                        title: 'Ritus',
                        subtitle: 'Ritus Budaya',
                        iconColor: const Color(0xFF4A2E1B),
                        bgColor: const Color(0xFFEFEBE9),
                        hoverColor: const Color(0xFFD7CCC8),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => RitusPage()),
                          );
                        },
                      ),
                      const SizedBox(width: 8),
                      _buildMenuButton(
                        context: context,
                        icon: Icons.music_note_rounded,
                        title: 'Musik',
                        subtitle: 'Musik Tradisional',
                        iconColor: const Color(0xFF4A2E1B),
                        bgColor: const Color(0xFFEFEBE9),
                        hoverColor: const Color(0xFFD7CCC8),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const MateriDinamisPage(title: 'Musik Tradisional Sikka'),
                            ),
                          );
                        },
                      ),
                      const SizedBox(width: 8),
                      _buildMenuButton(
                        context: context,
                        icon: Icons.accessibility_new_rounded,
                        title: 'Tarian',
                        subtitle: 'Tarian Tradisional',
                        iconColor: const Color(0xFF4A2E1B),
                        bgColor: const Color(0xFFEFEBE9),
                        hoverColor: const Color(0xFFD7CCC8),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const MateriDinamisPage(title: 'Tarian Tradisional Sikka'),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 30),

                  // Header Seksi Artikel & Tradisi
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Artikel & Tradisi',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF4A2E1B)),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DaftarArtikelPage(artikelList: _artikelList),
                            ),
                          );
                        },
                        child: const Text(
                          'Lihat Semua',
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFFD84315)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // SLIDER BANNER ARTIKEL & TRADISI (SATU-SATUNYA BANNER)
                  _buildArtikelBanner(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // WIDGET SLIDER BANNER ARTIKEL & TRADISI
  Widget _buildArtikelBanner(BuildContext context) {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: PageView.builder(
          controller: _artikelPageController,
          itemCount: _artikelList.length,
          onPageChanged: (index) {
            setState(() {
              _currentArtikelPage = index;
            });
          },
          itemBuilder: (context, index) {
            final artikel = _artikelList[index];
            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailArtikelPage(artikel: artikel),
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.network(
                          artikel['image']!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Container(
                            color: const Color(0xFF8D6E63),
                            child: const Center(
                              child: Icon(Icons.landscape_rounded, size: 60, color: Colors.white60),
                            ),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Colors.transparent, Colors.black.withValues(alpha: 0.6)],
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 12,
                          left: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFD54F),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              artikel['category'] ?? 'Artikel',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF4A2E1B),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          artikel['title']!,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF4A2E1B),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          artikel['subtitle']!,
                          style: const TextStyle(color: Colors.black54, fontSize: 12),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // WIDGET HELPER TOMBOL MENU
  Widget _buildMenuButton({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required Color iconColor,
    required Color bgColor,
    required Color hoverColor,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: Card(
        margin: EdgeInsets.zero,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          hoverColor: hoverColor,
          splashColor: hoverColor.withValues(alpha: 0.5),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  backgroundColor: bgColor,
                  radius: 22,
                  child: Icon(icon, color: iconColor, size: 22),
                ),
                const SizedBox(height: 8),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4A2E1B),
                    fontSize: 11,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.black45, fontSize: 9),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}