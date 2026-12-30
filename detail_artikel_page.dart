import 'package:flutter/material.dart';

class DetailArtikelPage extends StatelessWidget {
  final Map<String, String>? artikel;

  const DetailArtikelPage({Key? key, this.artikel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Data default jika dibuka tanpa argumen
    final title = artikel?['title'] ?? 'Mengenal Ragam Motif Tenun Ikat Sikka';
    final image = artikel?['image'] ?? 'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?auto=format&fit=crop&w=800&q=80';
    final content = artikel?['content'] ?? 'Tenun ikat Sikka bukan sekadar kain, melainkan simbol status adat, busana ritus, dan rekam jejak sejarah leluhur...';

    return Scaffold(
      backgroundColor: const Color(0xFFF9F6F0),
      appBar: AppBar(
        title: Text(
          title,
          style: const TextStyle(color: Color(0xFFFFFDE7), fontSize: 16),
        ),
        backgroundColor: const Color(0xFF4A2E1B),
        iconTheme: const IconThemeData(color: Color(0xFFFFFDE7)),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              image,
              height: 240,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4A2E1B),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    content,
                    style: const TextStyle(fontSize: 15, height: 1.6, color: Colors.black87),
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