import 'package:flutter/material.dart';
import 'belanja_page.dart';
import 'absen_page.dart';
import 'antrian_page.dart';
import 'todo_page.dart';
import 'keranjang_page.dart';

class ListLkpdPage extends StatelessWidget {
  ListLkpdPage({super.key});

  @override
  Widget build(BuildContext context) {
    final halaman = [
      {'judul': 'Soal 1 - Daftar Belanja', 'page': BelanjaPage()},
      {'judul': 'Soal 2 - Absensi Kelas', 'page': AbsenPage()},
      {'judul': 'Soal 3 - Antrian Kasir', 'page': AntrianPage()},
      {'judul': 'Soal 4 - To-Do List', 'page': TodoPage()},
      {'judul': 'Soal 5 - Keranjang Belanja', 'page': KeranjangPage()},
    ];

    return Scaffold(
      appBar: AppBar(title: Text('LKPD List Reaktif')),
      body: ListView.builder(
        itemCount: halaman.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(halaman[index]['judul'] as String),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                  halaman[index]['page'] as Widget,
                ),
              );
            },
          );
        },
      ),
    );
  }
}