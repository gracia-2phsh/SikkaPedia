class MateriModel {
  final int id;
  final String kategori;
  final String judul;
  final String deskripsi;
  final String? imageUrl;
  final String? pdfUrl;
  final String? videoLink;

  MateriModel({
    required this.id,
    required this.kategori,
    required this.judul,
    required this.deskripsi,
    this.imageUrl,
    this.pdfUrl,
    this.videoLink,
  });

  factory MateriModel.fromJson(Map<String, dynamic> json) {
    return MateriModel(
      id: json['id'] ?? 0,
      kategori: json['kategori'] ?? '',
      judul: json['nama_materi'] ?? '',
      deskripsi: json['penjelasan'] ?? '',
      // Menyesuaikan jalur URL gambar dari server Flask (port 8080)
      imageUrl: json['foto_url'] != null && json['foto_url'].toString().isNotEmpty 
          ? 'http://127.0.0.1:8080${json['foto_url']}' 
          : null,
      pdfUrl: json['pdf_url'] != null && json['pdf_url'].toString().isNotEmpty 
          ? 'http://127.0.0.1:8080${json['pdf_url']}' 
          : null,
      videoLink: json['video_link'],
    );
  }
}