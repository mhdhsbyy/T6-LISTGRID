import 'package:flutter/material.dart';
import 'package:t6_listgrid/detailBuku.dart';
import 'package:t6_listgrid/model/Buku.dart';

Widget DaftarListBuku() {
  Buku buku = Buku();

  return ListView.builder(
    itemCount: buku.data.length,
    itemBuilder: (context, index) {
      var list = buku.data[index];

      return Card(
        child: ListTile(
          leading: Image.network(list['cover']),
          trailing: Icon(Icons.arrow_right),
          title: Text(list['judul']),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailBukuPage(buku: buku.data[index])
              )
            );
          },
        ),
      );
    },
  );
}
