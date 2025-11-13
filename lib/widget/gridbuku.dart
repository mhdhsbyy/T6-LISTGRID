import 'package:flutter/material.dart';
import 'package:t6_listgrid/model/Buku.dart';
import 'package:t6_listgrid/detailBuku.dart';

Widget DaftarGridBuku() {
  Buku buku = Buku();

  return GridView.builder(
    itemCount: buku.data.length,
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 30,
      mainAxisSpacing: 30,
      childAspectRatio: 0.7,
    ),
    itemBuilder: (context, index) {
      var grid = buku.data[index];

      return MouseRegion(
        cursor: SystemMouseCursors.click, 
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DetailBukuPage(buku: grid),
              ),
            );
          },
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                    child: Image.network(
                      grid['cover'],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Text(
                    grid['judul'],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
