import 'package:flutter/material.dart';

class DetailBukuPage extends StatelessWidget {
  final Map<String, dynamic> buku;

  const DetailBukuPage({super.key, required this.buku});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Buku', style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.black,
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              // Judul Buku
              Text(
                buku['judul'],
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(fontWeight: FontWeight.bold, color: Colors.black),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 10),

              // Pengarang
              Text(
                "Pengarang: ${buku['Pengarang']}",
                style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
              ),

              const SizedBox(height: 20),

              // Gambar Buku
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  buku['cover'],
                  width: 200,
                  height: 250,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.broken_image, size: 100),
                ),
              ),

              const SizedBox(height: 20),

              // Deskripsi
              Text(
                buku['desc'],
                textAlign: TextAlign.justify,
                style: const TextStyle(fontSize: 16, height: 1.4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
