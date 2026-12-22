import 'package:flutter/material.dart';
import 'kategori_page.dart';
import 'cart_page.dart';
import 'stock_page.dart';
import 'bookmark_page.dart';
import 'attendance_page.dart';
import 'price_page.dart';
import 'rating_page.dart';
import 'filter_page.dart';
import 'grade_page.dart';
import 'emergency_page.dart';

class MapLkpdPage extends StatelessWidget {
  MapLkpdPage({super.key});

  @override
  Widget build(BuildContext context) {
    final halaman = [
      {'judul': 'Soal 1 - Daftar Kategori', 'page': KategoriPage()},
      {'judul': 'Soal 2 - Keranjang Belanja', 'page': CartPage()},
      {'judul': 'Soal 3 - Stok Barang', 'page': StockPage()},
      {'judul': 'Soal 4 - Bookmark', 'page': BookmarkPage()},
      {'judul': 'Soal 5 - Absensi', 'page': AttendancePage()},
      {'judul': 'Soal 6 - Harga Barang', 'page': PricePage()},
      {'judul': 'Soal 7 - Rating Pengguna', 'page': RatingPage()},
      {'judul': 'Soal 8 - Filter Aktif', 'page': FilterPage()},
      {'judul': 'Soal 9 - Nilai Siswa', 'page': GradePage()},
      {'judul': 'Soal 10 - Kontak Darurat', 'page': EmergencyPage()},
    ];

    return Scaffold(
      appBar: AppBar(title: Text('LKPD Reactive Map')),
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
                  builder: (context) => halaman[index]['page'] as Widget,
                ),
              );
            },
          );
        },
      ),
    );
  }
}