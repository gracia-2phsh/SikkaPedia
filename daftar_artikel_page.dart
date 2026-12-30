import 'package:flutter/material.dart';
import 'detail_artikel_page.dart';

class DaftarArtikelPage extends StatelessWidget {
  final List<Map<String, String>> artikelList;

  const DaftarArtikelPage({Key? key, required this.artikelList}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F6F0),
      appBar: AppBar(
        title: const Text(
          'Artikel & Tradisi Sikka',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFFFFFDE7),
            fontSize: 18,
          ),
        ),
        backgroundColor: const Color(0xFF4A2E1B),
        iconTheme: const IconThemeData(color: Color(0xFFFFFDE7)),
        elevation: 2,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: artikelList.length,
        itemBuilder: (context, index) {
          final artikel = artikelList[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 2,
            clipBehavior: Clip.antiAlias,
            child: InkWell(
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
                  Image.network(
                    artikel['image']!,
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 160,
                      color: const Color(0xFF8D6E63),
                      child: const Center(
                        child: Icon(Icons.image_not_supported_rounded, size: 48, color: Colors.white60),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFD54F),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            artikel['category'] ?? 'Artikel',
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF4A2E1B),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          artikel['title']!,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF4A2E1B),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          artikel['subtitle']!,
                          style: const TextStyle(fontSize: 13, color: Colors.black54, height: 1.4),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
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