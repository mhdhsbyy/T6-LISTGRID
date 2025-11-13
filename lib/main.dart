import 'package:flutter/material.dart';
import 'package:t6_listgrid/widget/gridbuku.dart';
import 'package:t6_listgrid/widget/listbuku.dart';

void main() {
  runApp(const BookApp());
}

class BookApp extends StatelessWidget {
  const BookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HalamanUtama(),
      title: 'Aplikasi Buku',
      debugShowCheckedModeBanner: false,
    );
  }
}

class HalamanUtama extends StatelessWidget {
  const HalamanUtama({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2, 
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Halaman Utama', 
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.black,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(60), 
            child: Container(
              color: Colors.grey,
              child: TabBar(
                indicatorColor: Colors.black,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.black,  
                tabs: [
                  Tab(text: 'Daftar List Buku', icon: Icon(Icons.list),),
                  Tab(text: 'Daftar Grid Buku', icon: Icon(Icons.grid_on),),
                ]
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: [
            DaftarListBuku(),
            DaftarGridBuku()
          ]
        ),
      )
    );
  }
}